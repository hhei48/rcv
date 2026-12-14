# 👨🏻‍💻 Resume & Cover Letter
My LaTeX resume and cover letter template.

Based on the [jakegut/resume](https://github.com/jakegut/resume) LaTeX resume template (MIT license).

## Usage
Enter the Nix development shell. Make sure Nix is installed.:
```sh
nix develop
```

Select a folder to edit:
```sh
cd folder
```

### Render
Render `main.tex` to a PDF file `main.pdf`:
```sh
render
```

### Watch Mode
Renders `main.tex` everytime it is changed:
```sh
watch
```
Pair with an auto-reloading PDF viewer to achieve "watch mode" (e.g., `Evince` on Linux).

### Clean Build Artifacts
Remove all build artifacts like `.aux`, `.log`, and `.pdf` files:
```sh
clean
```
