From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 SDDM prompts for password despite the user not having one (NixOS ISO)
Date: Thu, 07 Mar 2024 05:44:19 +0000
Message-ID: <293964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293964
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Testing the new [installation-cd-graphical-calamares-plasma6.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix) made available recently and it works fine but I noticed that when the lockscreen is activated, SDDM will prompt for a password despite the default iso user (nixos) does not have a password; which results in me being locked out of the iso since it won't take a blank password nor any character.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build iso with newest plasma6 graphical calamares module
2. Boot into iso
3. Lock the system

### Expected behavior
SDDM should just show the "Unlock" button and not prompt for a password

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[nixos@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7, NixOS, 24.05 (Uakari), 24.05.20240303.768bb87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/l5xja2y73b785kppa8glplaw3r584gvh-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293964
