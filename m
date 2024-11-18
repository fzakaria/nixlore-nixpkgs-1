From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zotero LibreOffice Integration problems
Date: Mon, 18 Nov 2024 14:11:26 +0000
Message-ID: <356969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356969
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I install Zotero stable from `nixos-unstable` channel, but I get error for integrating it LibreOffice.
## Steps To Reproduce

Steps to reproduce the behavior:

1. Open Zotero
2. Select Edit -> Settings -> Cite
3. Click "Install LibreOffice Add-in"
4. Error window appear

## Expected behavior

Doing add-in installation with automatic way or manual installation
## Screenshots

![Screenshot_20241118_205037](https://github.com/user-attachments/assets/444a6100-6da8-4a7a-a706-4186374c36be)

## Additional context

## Metadata
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux
copying path '/nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7-cachyos, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

```
## Notify maintainers
@AtilaSaraiva @justanotherariel @Aleksanaa

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356969
