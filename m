From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-desktopeditors: fails to launch with `GLib-CRITICAL`
Date: Wed, 26 Feb 2025 22:56:10 +0000
Message-ID: <385406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385406
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

OnlyOffice fails to launch.

### Steps to reproduce

1. Install `onlyoffice-desktopeditors` with latest unstable.
2. Run `onlyoffice-desktopeditors`.

### Expected behaviour

Application starts.

### Screenshots

_No response_

### Relevant log output

```console
$ onlyoffice-desktopeditors 

(DesktopEditors:3136151): GLib-CRITICAL **: 22:50:13.936: g_atomic_ref_count_dec: assertion 'old_value > 0' failed
```

### Additional context

It starts just fine with the latest `24.11`.
I'm running nix with Home-manager, using flakes.
You can see my setup at: https://github.com/giggio/dotfiles/tree/main/home-manager
Starting with `home.nix`. Packages are at `pkgs.nix`.
This is the commit to install using stable (because of this bug): https://github.com/giggio/dotfiles/commit/20d1fb58772c6dbdd116b40610b3d46a247d6d29

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/y11cs26gb9b1irv5hk776mra7hgy80bl-nix-info
copying path '/nix/store/y11cs26gb9b1irv5hk776mra7hgy80bl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-53-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/giggio/.nix-defexpr/channels/nixpkgs`


### Notify maintainers

@nh2
@gtrunsec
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385406
