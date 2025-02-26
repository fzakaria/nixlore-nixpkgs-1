From: "PickaxeHit" <PickaxeHit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Duplicated) stm32cubemx desktop file not found in plasma6 launcher
Date: Wed, 26 Feb 2025 10:18:31 +0000
Message-ID: <385215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385215
X-GitHub-Login: PickaxeHit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Same as #198152 but in KDE Plasma 6.3.0, STM32CubeMX not show in the launcher

### Steps to reproduce

1. Install stm32cubemx package from (unstable).
2. Restart DE.
3. No icon available in launcher.

### Expected behaviour

The icon in the launcher

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

When I tried to search `STM32CubeMX.desktop`,I found it in `/nix/store/73w9xaqv4rzw356myy2hs6jjg8rh3vsh-STM32CubeMX.desktop` but not linked to `/nix/store/v2ljy6fs69zaa8y33hcjnqzjbc67d7sc-user-environment/share/applications/`.

I'm sorry to duplicate that issue, but it seems be fixed in [this PR](https://github.com/NixOS/nixpkgs/pull/203422).

### System metadata

~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385215
