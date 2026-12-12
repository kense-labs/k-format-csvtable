import std;
import format_csvtable from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var t = format_csvtable::Table { .. }; var e = format_csvtable::Error { .. }; var s = str("1");
        for j in i % 8 { s.append(",2"); } let ok = format_csvtable::read_rows(s, i / 8 + 1, t, e);
        law(i, i / 8 == i % 8, ok, if ok { t.cols == i % 8 + 1 && t.rows == 1 && t.cells[0][..] == "1" } else { t.rows == 0 && e.row == 1 }); }
}
