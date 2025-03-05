From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Wed, 05 Mar 2025 17:01:57 +0000
Message-ID: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

With `gnomeExtensions.syncthing-indicator` and `syncthing` in `environment.systemPackages`, the extension is not usable at all, complaining it cannot find syncthing config when enabling.

### Steps to reproduce

1. Add `gnomeExtensions.syncthing-indicator` and `syncthing` to `environment.systemPackages`
2. Rebuild and re-login
3. Enable Syncthing Indicator extension

### Expected behaviour

The extension can be used to control syncthing

### Screenshots

https://github.com/user-attachments/assets/9bdc5241-f411-49be-87ca-592d1d37991a

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@honnip 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387334
