From: "cublae" <cublae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Thu, 24 Oct 2024 20:58:16 +0000
Message-ID: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023
X-GitHub-Login: cublae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam won't launch, gives steamui.so error on last commit if enabled via program.steam.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update flake.lock
2. Run steam
3. See the error

### Expected behavior
Successful launch of Steam

### Steam logs
```
UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Failed to load steamui.so - dlerror(): (null)
[2024-10-24 23:35:13] Shutdown
```
### Notify maintainers
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351023
