From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin doesn't show all (WEBP) image previews
Date: Tue, 01 Oct 2024 16:14:18 +0000
Message-ID: <345723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345723
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dolphin supports image previews, however it does not work with WEBP out-of-the-box.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.desktopManager.plasma6.enable = true`
2. Open Dolphin with previews enabled and icon view
3. Open a folder with WEBP images
4. Images show a placeholder icon
5. Can open in Gwenview as usual

### Expected behavior
I expect that all image formats supported by Gwenview would also be supported by Dolphin for previews.

Gwenview has a dependency on `qtimageformats`, and is installed with plasma by default. Adding `qtimageformats` to my config fixes this issue. Perhaps `qtimageformats` could be added as an optional dependency of `plasma6`, since `kimageformats` is already a required dependency in this way.

This is possibly also applicable to `plasma5`, since it doesn't use `qtimageformats` either.

### Screenshots
![image](https://github.com/user-attachments/assets/a50aca14-e02a-4534-9e2d-494a468f83ef)

### Notify maintainers

@SuperSandro2000 @K900 @omentic @oxalica @stuebinm @peterhoeg @Stzx @eclairevoyant @MinerSebas @fpletz @mjm 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5366.fbca5e745367`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345723
