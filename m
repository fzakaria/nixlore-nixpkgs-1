From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing extra tools for Ark in Plasma 6
Date: Mon, 13 May 2024 02:52:41 +0000
Message-ID: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package definition for [`kdePackages.ark`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/kde/gear/ark/default.nix#L7) does not specify the extra tools that can be used by Ark. The older definition [`libsForQt5.ark`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/kde/ark/default.nix#L33) contains extra tools such as `unar` to handle extra types of archives.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a `rar` file with Ark in Plasma 6

### Expected behavior
I could configure the extra tools for Ark by overriding package definition

### Notify maintainers
@K900 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240511.062ca2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pfc56yr7y3wflvbgnrpscf2n1m4j3xd7-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311240
