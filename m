From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-langservers-extracted
Date: Mon, 14 Oct 2024 18:29:07 +0000
Message-ID: <348596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348596
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build vscode-langservers-extracted-4.10.0

### Build log

```
error: builder for '/nix/store/ywzzbc1z5ncfma0zczgbbss2xz8n0x5d-vscode-langservers-extracted-4.10.0.drv' failed with exit code 2;
       last 10 log lines:
       >   npx browserslist@latest --update-db
       >   Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
       > [BABEL] Note: The code generator has deoptimised the styling of /nix/store/nxhv489xhhlm3bxql87y599x2mlf8wnf-vscodium-1.94.1.24283/lib/vscode/resources/app/extensions/html-language-features/server/dist/node/htmlServerMain.js as it exceeds the max of 500KB.
       > Successfully compiled 1 file with Babel (4116ms).
       > Browserslist: caniuse-lite is outdated. Please run:
       >   npx browserslist@latest --update-db
       >   Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
       > Successfully compiled 1 file with Babel (2287ms).
       > babel:
       >   /nix/store/nxhv489xhhlm3bxql87y599x2mlf8wnf-vscodium-1.94.1.24283/lib/vscode/resources/app/extensions/markdown-language-features/server/dist/node does not exist
       For full logs, run 'nix log /nix/store/ywzzbc1z5ncfma0zczgbbss2xz8n0x5d-vscode-langservers-extracted-4.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/q9a0w8xcf2hnyycrnpwlpld6l9q9s35i-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lfcggrah128mp7bg97mi0dn8i5v8va9n-neovim-0.9.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2g81ismj5721i51csxayg3sinq3islmx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7l6jp3d7lj51fw6v7hci4mkcwmjjmg5i-nixos-system-nixos-24.05.20241012.a3f9ad6.drv' failed to build

```



### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
➜ nixos (master) ✗ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.05 (Uakari), 24.05.20241006.ecbc1ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/5cypwijbjdxmr4i7ckpq1in7f09547fc-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348596
