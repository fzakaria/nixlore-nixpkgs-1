From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plausible (staging-next)
Date: Sat, 12 Jul 2025 06:17:13 +0000
Message-ID: <424513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424513
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- https://github.com/NixOS/nixpkgs/pull/422427

### Steps to reproduce

Plausible fails to build on the current staging-next branch: https://github.com/NixOS/nixpkgs/pull/422427

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302340776#tabs-buildsteps

### Relevant log output

```console
==> nimble_options
Compiling 3 files (.ex)
Generated nimble_options app
==> nimble_parsec
Compiling 4 files (.ex)
Generated nimble_parsec app
escript: Not an archive file
==> plausible
** (Mix) Could not compile dependency :gproc, "/nix/store/dipq10y0fnpxlzg5kxywdpz0i26anzc5-rebar3-3.25.0/bin/rebar3 bare compile --paths /build/source/_build/ce/lib/*/ebin" command failed. Errors may have been logged above. You can recompile this dependency with "mix deps.compile gproc --force", update it with "mix deps.update gproc" or clean it with "mix deps.clean gproc"
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11, nixpkgs"`
 - nixpkgs: `/nix/store/g2d47shkdgamr3mlicjyzfxysk3dycnr-nixpkgs/nixpkgs`

### Notify maintainers

@xanderio @blitz @snue 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424513
