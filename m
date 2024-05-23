From: "varappdev" <varappdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Floorp PWA desktop files assume floorp is installed to /usr/bin
Date: Thu, 23 May 2024 22:17:02 +0000
Message-ID: <314115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314115
X-GitHub-Login: varappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing a PWA using the Floorp browser (experimental toggle in settings), the installed desktop file uses /usr/bin/floorp as the path for the browser to run said PWA.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Floorp
2. Enable experimental PWAs in settings
3. Install a PWA, e.g. Github or Excalidraw
4. Close the newly spawned PWA window
5. Try to launch the same PWA from your DE's application launcher

### Expected behavior
The PWA opens.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/51715529/daf4e414-622d-485a-9a0f-bcd721e6c581)

### Additional context
[upstream bug report](https://github.com/Floorp-Projects/Floorp/issues/1176), using flakes, installed via `home.packages`

### Notify maintainers

@christoph-heiss

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1-zen1, NixOS, 24.05 (Uakari), 24.05.20240521.5710852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314115
