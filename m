From: "Biepa" <Biepa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krename - 'This program is not installed setuid root - "user" CIFS mounts not supported.'
Date: Thu, 14 Mar 2024 11:33:04 +0000
Message-ID: <295855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295855
X-GitHub-Login: Biepa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing "krename" as user or root is showing the error "This program is not installed setuid root -  "user" CIFS mounts not supported." when trying to access shares. So I assume there needs to be an adjustment in the installation of this tool.
The shares are working fine with Dolphin and other tools.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install "krename"
2. Start it
3. Try to access a share

### Expected behavior
To be able to access shares as it works with Dolphin even when installing krename as a user.

### Screenshots
![Screenshot_20240314_122438](https://github.com/NixOS/nixpkgs/assets/25102748/32eebcc7-ce4d-403d-a649-82a97f945044)


### Notify maintainers
@peterhoeg 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240312.0ad13a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/k5l01g2zwhysjyl5zjvg5zxnj0lyxpp1-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295855
