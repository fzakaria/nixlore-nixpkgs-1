From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plex-desktop
Date: Sat, 08 Feb 2025 23:29:49 +0000
Message-ID: <380489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380489
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run sudo `nixos-rebuild switch --upgrade` on `nixos-unstable` with `plex-desktop` unstable already installed.

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/sdkvkiq8jny86p04k8pmywvfcf2nqxf2-plex-desktop-1.101.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/j0gi6k6im065ihmv87x1x2y5mghs41ms-plex-desktop-1.101.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nj3rl67lgjv35lgb0n22nbc2xk73lm3p-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/93qwvqv7s5rh50r1cf4f8yx2w0hqwqnc-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pjs4sw989bdmmn0qbj13d8rz9m3ivgfb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwqd90g1qsp1a69ms48y3kj05fmp4sc2-nixos-system-nixos-25.05beta750629.a79cfe0ebd24.drv' failed to build
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05beta747653.799ba5bffed0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@detroyejr 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380489
