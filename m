From: "mugiwarix" <mugiwarix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Burpsuite integrated browser doesn't work (unstable channel, version 2024.6.6)
Date: Wed, 28 Aug 2024 20:19:35 +0000
Message-ID: <338013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338013
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In Burpsuite unstable (current version 2024.6.6) the integrated chromium browser doesn't work.

### Steps To Reproduce
1. Open Burpsuite.
2. Go to "Intercept" tab in the "Proxy" section.
3. Click on "Open browser" button.

### Expected behavior
When you click "Open browser" button on "Proxy" section the integrated chromium browser should start.

### Additional context
The bug is not present in stable version (2024.1.1.4).

### Notify maintainers
@benno

### Metadata
```
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`
 ```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338013
