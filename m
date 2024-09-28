From: "vadim-su" <vadim-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft Edge Sidebar and copilot doesn't work
Date: Sat, 28 Sep 2024 15:38:53 +0000
Message-ID: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125
X-GitHub-Login: vadim-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sidebar and its part copilot don't work. The copilot button is unclickable. In general, it should be related problems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Instal Microsoft Edge
2. Run Edge

### Expected behavior
When I run edge I want to get to the right panel and copilot access.

### Screenshots
![image](https://github.com/user-attachments/assets/f6b9b958-c547-4729-8a61-927e5c6b3550)

### Notify maintainers
@zanculmarktum
@kuwii
@rhysmdnz

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11pre686457.4471f9f67fe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345125
