From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Thu, 09 Jan 2025 16:29:37 +0000
Message-ID: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running a game with the  GE-Proton9-22 wine version fails.

Logs:
```
lutris-wrapper: NEKOPARA
Failed to execute process '/home/aeru/.local/share/lutris/runtime/umu/umu_run.py /home/aeru/downloads/games/tools/cmd.exe /k run.bat'. Check that the file exists
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install protonGE from ProtonUpQt
2. Install a windows game in lutris, in the `Runner Options` tab select the GE-Proton9-22 `Wine Version`
3. Run the game
4. Open logs after the app crashed


## Expected behavior
The Game should start up

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(ariel): `"nixos-23.11"`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`

```

## Notify maintainers
@Madouura 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372422
