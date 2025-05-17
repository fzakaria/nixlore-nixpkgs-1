From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolphin-emu: netplay cannot be used with regular linux builds as revision does not match
Date: Sat, 17 May 2025 16:22:15 +0000
Message-ID: <408037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408037
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

nix versions of `dolphin-emu` have the revision format "refs/head/(version)", whereas regular linux versions use the git commit hash, meaning they become incompatible. git commit hash shouldn't affect reproducibility

### Steps to reproduce

1. install `dolphin-emu` on a computer with nix on it
2. install it on a computer without nix on it
3. try to netplay
4. it does not work

### Expected behaviour

it should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
[lily@dawn:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.717921.5d736263df90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408037
