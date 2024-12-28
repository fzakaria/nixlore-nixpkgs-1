From: "lalityalamanchili" <lalityalamanchili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kitty
Date: Sat, 28 Dec 2024 09:45:53 +0000
Message-ID: <368765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368765
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *kitty*

## Build log

Build Log
```
building the system configuration...
error: builder for '/nix/store/xp40zn68k9xrlazi8m69jbliac51mnbn-kitty-0.38.0.drv' failed with exit code 1;
       last 25 log lines:
       > kitty/core_text.m:1111:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
       >  1111 |     METHODB(postscript_name, METH_NOARGS),
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
       >   141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
       >       |                                         ^~~~~~~~~~~~~~~~~
       > kitty/core_text.m:1112:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
       >  1112 |     METHODB(get_variable_data, METH_NOARGS),
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
       >   141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
       >       |                                         ^~~~~~~~~~~~~~~~~
       > kitty/core_text.m:1115:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
       >  1115 |     METHODB(get_variation, METH_NOARGS),
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
       >   141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
       >       |                                         ^~~~~~~~~~~~~~~~~
       > kitty/core_text.m:1116:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
       >  1116 |     METHODB(identify_for_debug, METH_NOARGS),
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
       >   141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
       >       |                                         ^~~~~~~~~~~~~~~~~
       > 5 errors generated.
       For full logs, run 'nix log /nix/store/xp40zn68k9xrlazi8m69jbliac51mnbn-kitty-0.38.0.drv'.
error: 1 dependencies of derivation '/nix/store/mrpw5wk5biqg3hfvsa54lns8dd1m3pqq-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5s9h9vx5f2bgy9q8hfsmj25hgzysn46g-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/50gh24wrn5z4nv4ag7vq4csc6pzj3sl9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jazd6832i243hrgpjhc3qqxk1syrnpa1-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qx9b5bb4a17z33xnhk32fn15x89rv7l3-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/da2pd8pak628bq51a4ib8wk7sfkhpli5-activation-lalit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sfmddbbcs4pg3pqq3f2h7bpnq0rcxvpb-darwin-system-25.05pre-git+darwin4.bc03f78.drv' failed to build
```
## Additional context

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/67jxrm0qawiwvhvhakqrfzq65hpjjm8w-source`

## Notify maintainers

@camelpunch

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368765
