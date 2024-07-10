From: "oomfiee" <oomfiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RPCS3 isnt able to interact with controllers (due to missing permissions)
Date: Wed, 10 Jul 2024 17:49:39 +0000
Message-ID: <326155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326155
X-GitHub-Login: oomfiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
RPCS3 isnt able to interact with controllers due to missing permission.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... install RPCS3.
2. ... open the pads settings.
3. ... look at log

### Expected behavior
RPCS3 is able to interact with controllers/pads with the right permissions

### Screenshots
![Screenshot_20240710_204641](https://github.com/NixOS/nixpkgs/assets/80048740/2591d416-0ae5-4a09-9f31-bef506399da3)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[oomfie@bnuy:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326155
