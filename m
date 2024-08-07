From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbclPackages.nyxt
Date: Wed, 07 Aug 2024 01:17:12 +0000
Message-ID: <332862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332862
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nyxt

### Build log

[error.txt](https://github.com/user-attachments/files/16517103/error.txt)

Hits this error

```
; compiling file "NYXT:SOURCE;RENDERER;GI-GTK.LISP.NEWEST" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/source/renderer/gi-gtk-tmpUNNGT9CF.fasl
; compilation finished in 0:00:00.033
[undoing binding stack and other enclosing state... done]
Forced compaction moved 1565 pages
post-GC failure
Ptr 0x1002f64c07 @ 1042350230 (lispobj 1042350003,pg33898,h=34ac39 sees no allocation mark
post-GC failure
Ptr 0x1002f6b507 @ 1054ee0110 (lispobj 1054ee0003,pg43484,h=48bc39 sees no allocation mark
Ptr 0x1002f6b517 @ 1054ee0170 (lispobj 1054ee0003,pg43484,h=48bc39 sees no allocation mark
Ptr 0x1002f64c17 @ 1042350290 (lispobj 1042350003,pg33898,h=34ac39 sees no allocation mark
```

### Additional context

FFI problem?

Package is also out of date, 3.11.8 is now available.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240719.50245c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5qpb01vm2v4r6v0brb58rg411nrv588d-source`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332862
