From: "CrazyWolf13" <CrazyWolf13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-gui: Unable to start on amd64
Date: Fri, 17 Jan 2025 21:35:02 +0000
Message-ID: <374645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374645
X-GitHub-Login: CrazyWolf13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

ProtonVPN gui does not start anymore it worked some time ago, I only remeber the following big changes I made:
- Switch from stable to unstable
- Install opensource nvidia drivers

### Steps to reproduce

1. Install protonvpn-gui
2.  Start protonvpn-gui

### Expected behaviour

I expect protonvpn to lauch a gui.

### Screenshots

![Image](https://github.com/user-attachments/assets/2da4fbba-b414-43df-a98f-5d8d9e83a9de)

### Relevant log output

```console
Unsure where to get this, journalctl -u protonvpn-gui and journalctl -u protonvpn-gui did not show anything.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05beta738172.eb62e6aa39ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@SebTM 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/374645
