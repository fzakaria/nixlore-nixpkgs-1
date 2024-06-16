From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enlightenment: default applications dialog is empty
Date: Sun, 16 Jun 2024 11:33:56 +0000
Message-ID: <320236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320236
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Enlightenment dialog to set general default applications is empty. No file type is listed.

### Steps To Reproduce
1. Go to the Main menu in the Enlightenment DE
2. Select Settings -> All -> Apps -> Default Applications
3. The dialog is launched with no file type available

### Expected behavior
A set of file types should be presented, and the available applications to choose from to associate with each file type.

### Screenshots
![shot-2024-06-16_08-31-10](https://github.com/NixOS/nixpkgs/assets/1217934/d19005e6-ee7c-4442-82c4-9bf66f876b87)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4, NixOS, 24.11 (Vicuna), 24.11.git.3b18d2a9eac7`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/320236
