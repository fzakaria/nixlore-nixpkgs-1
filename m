From: "manuher" <manuher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dbeaver-bin
Date: Fri, 08 Nov 2024 12:44:06 +0000
Message-ID: <354475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354475
X-GitHub-Login: manuher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *dbeaver-bin* on aarch64_darwin

### Build log
```
error: builder for '/nix/store/dnp9lklrqprn1xvj0s5b8rqnf5p8hx4h-dbeaver-bin-24.2.3.drv' failed with exit code 1;                                                                                                      
       last 7 log lines:                                                                                                                                                                                              
       > Running phase: unpackPhase                                                                                                                                                                                   
       > unpacking source archive /nix/store/cf9z13r1vvffw85naaxqkq78jylmn0zc-dbeaver-ce-24.2.3-macos-aarch64.dmg                                                                                                     
       > source root is dbeaver.app                                                                                                                                                                                   
       > setting SOURCE_DATE_EPOCH to timestamp 1730999811 of file dbeaver.app/Contents/Eclipse/plugins/org.jkiss.bundle.jfreechart_1.5.4/README.md                                                                   
       > warning: file dbeaver.app/Contents/Eclipse/plugins/org.jkiss.bundle.jfreechart_1.5.4/README.md may be generated; SOURCE_DATE_EPOCH may be non-deterministic
       > Running phase: patchPhase
       > substitute(): ERROR: file 'dbeaver.ini' does not exist
```
### Additional context

It seems like [this commit](https://github.com/NixOS/nixpkgs/commit/100a0fa0af68b1146bda1c94e7ff0c9ef577488b) broke the build at least for darwin aarch64.

### Notify maintainers

@GuillaumeDesforges

@gepbird
@mkg20001
@yzx9

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/y8pbnccb8bc1p8fchx7zkb0874yblrg3-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354475
