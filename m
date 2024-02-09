From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing (oreo-cursors-plus) package that shows on nixpkgs search.
Date: Fri, 09 Feb 2024 06:08:55 +0000
Message-ID: <287388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287388
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

oreo-cursors-plus returns a search result on the nixpkgs search site "https://search.nixos.org/packages#". However, it doesn't return as a valid package option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Search https://search.nixos.org/packages# for "oreo-cursors-plus", to return a result.
2. Follow directions on NixOS configuration or on nix-env.

### Expected behavior
A clear and concise description of what you expected to happen.
It should simply install, but it returns errors showing it does not exist as a derivation or package.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.3496.a77ab169a83a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`




```
![2024-02-08-215626_hyprshot](https://github.com/NixOS/nixpkgs/assets/140302424/18c5c18a-c58d-46bc-b1ab-9ac9f08ec6f7)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287388
