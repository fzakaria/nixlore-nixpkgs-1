From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdfstudioviewer
Date: Fri, 29 Nov 2024 17:58:13 +0000
Message-ID: <360176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360176
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build pdfstudioviewer

## Build log
```
PDFStudioViewer_linux64.deb> trying https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.deb
PDFStudioViewer_linux64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
PDFStudioViewer_linux64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
PDFStudioViewer_linux64.deb> 100  159M  100  159M    0     0   733k      0  0:03:43  0:03:43 --:--:--  668k
error: hash mismatch in fixed-output derivation '/nix/store/vq9zjqjqffmrh3kq2rfwryjcb023a5w7-PDFStudioViewer_linux64.deb.drv':
         specified: sha256-JQx5yJLjwW4VRXLM+/VNDXFN8ZcHJxlxyKDIzc++hEs=
            got:    sha256-hxReGuyGsBiEr7wWxWzQUQvxk11sgF9HkJ07L9i+e+0=
error: 1 dependencies of derivation '/nix/store/05mald3jk8zdw87k47bggdzb9hxp22gm-pdfstudioviewer-2023.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hwha0q8zbbv2gqqlvpgmin73hdm19ys-pdfstudioviewer-2023.0.3.drv' failed to build
```
## Additional context

Probably the package got updated, but this should be checked

## Metadata
```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241128.251e822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/6adv0yxjghqny1ip70j1piib30fkqldg-source`
```
## Notify maintainers
@PhilippWoelfel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360176
