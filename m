From: "xqtc161" <xqtc161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slskd wants to generate acme certs despite nginx being disabled
Date: Mon, 19 Feb 2024 13:33:42 +0000
Message-ID: <289964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289964
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `slskd`
2. set `nginx.enabled=false;`
3. rebuild

### Expected behavior
Hosting the web ui on standard port without nginx as a webserver

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/65857432/e7c504ed-0ef2-4096-af72-bdce0cd59201)

### Additional context

### Notify maintainers
@ppom0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289964
