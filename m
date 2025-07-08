From: "TeRubaus" <TeRubaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lean4
Date: Tue, 08 Jul 2025 12:07:49 +0000
Message-ID: <423461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423461
X-GitHub-Login: TeRubaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```bash
nix shell 'nixpkgs#lean4'
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301446155

### Relevant log output

```console
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/GeneralizeTelescope.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/FunInfo.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ForEachExpr.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Basic.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ArgsPacker.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ArgsPacker/Basic.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ExprTraverse.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ExprLens.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ExprDefEq.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Eval.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Eqns.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/DiscrTreeTypes.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/DiscrTree.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Diagnostics.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/DecLevel.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CtorRecognizer.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Constructions.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Constructions/RecOn.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Constructions/NoConfusion.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Constructions/CasesOn.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Constructions/BRecOn.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/WHNF.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/UnificationHint.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/TransparencyMode.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Transform.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Tactic.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CongrTheorems.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CompletionName.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CollectMVars.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CollectFVars.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CoeAttr.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Coe.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Closure.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/CheckTactic.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Check.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/Canonicalizer.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/BinderNameHint.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/AppBuilder.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/AbstractNestedProofs.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/AbstractMVars.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Meta/ACLt.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Message.c
[    ] Building /build/source/stage0/src/../stdlib//Lean/Log.c
[    ] Building /build/source/stage0/src/../stdlib//Lean.c
[ 65%] Built target make_stdlib
make[3]: *** [Makefile:146: all] Error 2
make[2]: *** [CMakeFiles/stage0.dir/build.make:86: stage0-prefix/src/stage0-stamp/stage0-build] Error 2
make[1]: *** [CMakeFiles/Makefile2:132: CMakeFiles/stage0.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/d80nam6875kvkf1l5wcmvz33f0n640zd-nixos-25.05.802216.55d1f923c480/nixos`

### Notify maintainers

@Coda-Coda @jthulhu

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423461
