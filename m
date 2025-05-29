From: "xNyfPtx" <xNyfPtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: slow page loading speeds on 25.05.
Date: Thu, 29 May 2025 00:25:38 +0000
Message-ID: <411932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411932
X-GitHub-Login: xNyfPtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Librewolf and other Firefox-based and Chromium-browsers load pages slowly and have lower performance on 25.05 or an upgrade from 24.11 to 25.05 on [my current config](https://github.com/xNyfPtx/nix-config).

### Steps to reproduce

1.  Clone my configuration on the home folder due to dotfiles being symlinked:
  ```
  git clone https://github.com/xNyfPtx/nix-config.git
  ```
2. Build via flakes:
  ```
  sudo nixos-rebuild switch --flake .#host --show-trace --print-build-logs --verbose
  ```
3. Use Librewolf or any browser.

### Expected behaviour

Load page at normal speeds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have tested this via [https://browserbench.org/Speedometer3.0/](https://browserbench.org/Speedometer3.0/). Librewolf loads slowly on an upgrade from 24.11 to 25.05 and a fresh install 25.05 with my configuration. I have made a [post](https://discourse.nixos.org/t/librewolf-slower-upgrading-to-25-05-from-24-11/64824) in Discourse. The first few pages that you open load normally and then the rest don't load that fast or not load at al. This applies to other browsers too like Ungoogled Chromium or Firefox

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`

### Notify maintainers

@squalus @DominicWrege @fpletz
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
GitHub: https://github.com/NixOS/nixpkgs/issues/411932
