From: "drako-esoteric" <drako-esoteric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad: 2025.3 fails to build
Date: Sat, 01 Mar 2025 07:07:03 +0000
Message-ID: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996
X-GitHub-Login: drako-esoteric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When upgrading from Mullvad 2025.2 -> 2025.3, there is a build error that seems related to ```apisocks5```.

### Steps to reproduce

Under and unstable nixpkgs installation, set ```services.mullvad-vpn.enable``` to ```true```, and attempt a rebuild (```nixos-rebuild switch```)

### Expected behaviour

Mullvad 2025.2 -> 2025.3 upgrade should happen without error.

### Screenshots

![Image](https://github.com/user-attachments/assets/4a24da1b-dba7-4bad-8ce9-b21aedea2ed4)

### Relevant log output

```console
Had to pastebin because the log exceeded the text limit.

https://pastebin.com/UsuBBs8v
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250226.5135c59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vdyq3cl640n39sclkc8br4xgd09fdj2w-source`

### Notify maintainers

@cole-h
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385996
