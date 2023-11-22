From: "lcnbr" <lcnbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsys-ui not seeing opengl
Date: Wed, 22 Nov 2023 15:11:49 +0000
Message-ID: <269215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269215
X-GitHub-Login: lcnbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when launching nsys-ui from the cli, I get the following error:

```
Warning: Failed to get OpenGL version. OpenGL version 2.0 or higher is required.
OpenGL version is too low (0). Falling back to Mesa software rendering.
qt.qpa.wayland: Creating a fake screen in order for Qt not to crash
qt.qpa.wayland: Creating a fake screen in order for Qt not to crash
```
### Steps To Reproduce

I added the line `cudaPackages_12_2.cudatoolkit` to my nixos config: https://github.com/lcnbr/nixosConf/blob/ded6634f1d1edee1c24cdf2cc27e6556c17fd0bb/home-manager/packages/default.nix#L16C5-L16C34


### Notify maintainers

@ConnorBaker @samuela @SomeoneSerge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269215
