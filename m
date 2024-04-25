From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcmanfm-qt: no icons shown
Date: Thu, 25 Apr 2024 09:37:32 +0000
Message-ID: <306741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306741
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since #305107 `pcmanfm-qt` doesn't show icons anymore. It worked before the update and i didn't change anything related to icons/themes (i have them set by `home-manager`).

Thumbnails of pictures are still shown.

### Steps To Reproduce
1. just launch `pcmanfm-qt`

### Expected behavior
`pcmanfm-qt` showing icons for directories, file types etc.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/64630479/836d832c-833d-4b21-bb38-d461f1076598)

### Notify maintainers
@romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05pre615930.572af610f615`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306741
