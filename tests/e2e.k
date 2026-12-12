import std;
import format_csvtable from "..";

fn main() {
    var t = format_csvtable::Table { .. }; var err = format_csvtable::Error { .. };
    assert(format_csvtable::read_rows("1,\"a,\"\"b\"\r\n2,\n", 2, t, err) && t.rows == 2 && t.cells[1][..] == "a,\"b" && t.cells[3].len == 0);
    let x, ok = format_csvtable::integer(t, 1, 0); assert(ok && x == 2);
    var out: u8[>..] = []; format_csvtable::write_rows(t, out); var u = format_csvtable::Table { .. };
    assert(format_csvtable::read_rows(out, 2, u, err) && u.cells[1][..] == t.cells[1][..]);
    assert(!format_csvtable::read_rows("1,2\n\"bad", 2, t, err) && t.rows == 2 && err.row == 2);
    print("E2E OK");
}
