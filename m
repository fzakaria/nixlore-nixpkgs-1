From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-langservers-extracted
Date: Sun, 18 Aug 2024 07:35:51 +0000
Message-ID: <335533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335533
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build [vscode-langservers-extracted](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix)

### Build log

```
error: builder for '/nix/store/s5rqa2zbdas3k4y6s79wnl4213799iyr-vscode-langservers-extracted-4.10.0.drv' failed with exit code 2;
       last 10 log lines:
       >   npx browserslist@latest --update-db
       >   Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
       > [BABEL] Note: The code generator has deoptimised the styling of /build/resources/app/extensions/html-language-features/server/dist/node/htmlServerMain.js as it exceeds the max of 500KB.
       > Successfully compiled 1 file with Babel (27050ms).
       > Browserslist: caniuse-lite is outdated. Please run:
       >   npx browserslist@latest --update-db
       >   Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
       > Successfully compiled 1 file with Babel (11851ms).
       > babel:
       >   ../resources/app/extensions/markdown-language-features/server/dist/node does not exist
       For full logs, run 'nix log /nix/store/s5rqa2zbdas3k4y6s79wnl4213799iyr-vscode-langservers-extracted-4.10.0.drv'.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@Lord-Valen 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info
copying path '/nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/54rrlalsr04pf1kndablzqhvkfmgy7id-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335533
