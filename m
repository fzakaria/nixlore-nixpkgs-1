From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hurl
Date: Tue, 30 Jul 2024 22:17:49 +0000
Message-ID: <331169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331169
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build hurl

### Build log
```
error: builder for '/nix/store/nacay3y1psg62nrmck1xwhg19hmf32cx-hurl-4.3.0.drv' failed with exit code 101;
       last 10 log lines:
       >    |     |
       >    |     field in this variant
       >    |
       > help: consider changing the field to be of unit type to suppress this warning while preserving the field numbering, or remove the field
       >    |
       > 35 |     GenericError(()),
       >    |                  ~~
       >
       > error: could not compile `hurl` (lib) due to 7 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/nacay3y1psg62nrmck1xwhg19hmf32cx-hurl-4.3.0.drv'.
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331169
