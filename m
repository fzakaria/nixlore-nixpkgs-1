From: "EliteAMDGamer" <EliteAMDGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kate: Can't save files needing elevated privileges.
Date: Mon, 23 Jun 2025 17:10:49 +0000
Message-ID: <419327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419327
X-GitHub-Login: EliteAMDGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In kde 6.4 it seems like a change happened to policykit on nix. I can no longer save changes to configuration.nix or flake.nix when they are set to root. as kate no longer prompts for a password on save. I did ask on the kate matrix and they sent me here. Flatpak is also affected.  I can make a bugs.kde.org report if this is not a nix issue.
I saw there was a kde gear backport 3 weeks ago but it had worked fine tell 6.4.

### Steps to reproduce

1. Open a root config file.  Nix config or flake.
2 Use save or ctrl+s 

### Expected behaviour

Promps user to enter password. 

### Screenshots

![Image](https://github.com/user-attachments/assets/b54688cd-f419-4484-99cc-6dcc9f521b81)

### Relevant log output

```console
╰─ kate
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```

### Additional context

kate prints no real time logs when running from terminal so I have none to give.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-rc2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419327
