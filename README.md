# Bocetos

Design proposals for [Daftar](https://elcuaderno.github.io), the native apps for a Markdown vault in Git. _Bocetos_ is Spanish for "sketches". Each proposal is one page with real pictures of the apps, and the same page as a PDF. They are shown at <https://elcuaderno.github.io/bocetos/>.

| Proposal | Date | State | PDF |
| --- | --- | --- | --- |
| [New faces and colours](https://elcuaderno.github.io/bocetos/faces-and-colours/) | 2026-12-24 | released in part: the logos, the app icon and four themes; the other themes and icons, and the scenes, are open | [faces-and-colours.pdf](site/faces-and-colours/faces-and-colours.pdf) |
| [A calmer Daftar](https://elcuaderno.github.io/bocetos/calm-look/) | 2026-12-22 | released | [calm-look.pdf](site/calm-look/calm-look.pdf) |

## Add a proposal

1. Make `site/<name>/index.html`, with its pictures in `site/<name>/img/`. It loads nothing from another host.
2. Run `just pdf <name>`, which needs Google Chrome, and look at the PDF.
3. Add it to the table above and to `site/index.html`, and run `just ci`.

A push to `main` publishes `site/` to GitHub Pages.

## Licence

The pages and pictures are under the [MIT licence](LICENSE). The Literata typeface in `site/fonts/` is under the [SIL Open Font License](site/fonts/OFL.txt).
