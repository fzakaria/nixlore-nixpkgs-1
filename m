From: "sonjiku" <sonjiku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regreet program theming options need lib.mkDefault or lib.mkForce to build
Date: Fri, 27 Sep 2024 14:43:27 +0000
Message-ID: <344900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344900
X-GitHub-Login: sonjiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error when building NixOS config, prompting me to use `lib.mkForce` or `lib.mkDefault` when setting things in `programs.regreet.settings.GTK`

### Steps To Reproduce
Steps to reproduce the behavior:
- Try to set any of the GTK Theming options for the regreet program.
- Try to build the configuration
- Get an error prompting you to use lib.mkForce or lib.mkDefault when setting the theming options.

### Expected behavior
I believe I shouldn't be prompted to use lib.mkForce or lib.mkDefault to set option for this program option, as I'm not requested to do that for anythign else.

### Notify maintainers
@Enzime

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240717_464e5925`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344900
