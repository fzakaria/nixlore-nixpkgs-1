From: "nanachi-gh" <nanachi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer: missing service
Date: Tue, 26 Dec 2023 12:40:14 +0000
Message-ID: <276910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276910
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Teamviewer daemon is missing
observed in both nix-shell and home-manager installation

### Steps To Reproduce
Steps to reproduce the behavior:
1. install teamviewer 
2. launch teamviewer

### Expected behavior
systemctl starts teamviewerd.service and teamviewer launches.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/97749920/48a300ab-fc6a-4a45-9c7c-b9af3e3e7aaf)


### Additional context
```console
[user@system:~]$ sudo teamviewer --daemon start

systemctl start teamviewerd.service
Failed to start teamviewerd.service: Unit teamviewerd.service not found.
```

### Notify maintainers
@jagajaga 
@jraygauthier 
@gador 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20231214.b29ed10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(bunny): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/bunny/.nix-defexpr/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276910
