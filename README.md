# Occurrence of every color on Ferudun’s greedy diagonal

## Original statement

Does every nonnegative integer occur as a color on the main diagonal of the greedy square coloring?

## Source or original work

Alper Ferudun, OEIS A401737, revision four. The source entry and preceding public inventory are cited.

## Definitions and assumptions

The array is indexed by natural pairs from zero. At each cell choose the least nonnegative color that does not complete a monochromatic axis-parallel square of a permitted positive side.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

First appearances of colors on the diagonal of a greedy square coloring

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401737.seq

Paper 6b372b35a963632cc7b96235 / 8 / root

SHA-256: 182ce5e41f96650a16000a8fcec2348a8993006a694e062bf4b992630a015f12

OEIS A401737, revision four, lines 5 to 7 and 11 to 18, first conjecture and greedy rule

%N A401737 Least k such that A401736(k) = n.
%C A401737 Also the positions of successive records of A401736. Each new record exceeds the preceding record by 1, since every smaller color has an earlier diagonal witness. Thus a(n) is strictly increasing on its domain.
%C A401737 Conjecture: a(n) exists for every n. By the preceding no-skips property, this is equivalent to the conjecture that A401736 is unbounded.
%o A401737 (Python)
%o A401737 def A(N):  # [A401736(0), ..., A401736(N-1)], A401736(n) = T(n,n)
%o A401737     T = [[0]*N for _ in range(N)]  # T[y][x] = T(x,y), filled row by row
%o A401737     for y in range(N):
%o A401737         for x in range(N):
%o A401737             s = {T[y][x-d] for d in range(1, min(x, y)+1) if T[y][x-d] == T[y-d][x] == T[y-d][x-d]}
%o A401737             T[y][x] = min(set(range(len(s)+1)) - s)
%o A401737     return [T[n][n] for n in range(N)]
