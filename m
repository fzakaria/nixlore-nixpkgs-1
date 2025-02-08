From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli and swagger-cli (nodejs: noBrokenSymlinks)
Date: Sat, 08 Feb 2025 05:31:17 +0000
Message-ID: <380227.c2644517168@nixpkgs.nixlore.dev>
In-Reply-To: <380227@nixpkgs.nixlore.dev>
References: <380227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380227#issuecomment-2644517168
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hook added in #370750

Seems like colloid-icon-theme and trilium-next-desktop have the same error.

```
checking for references to /build/ in /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28...
patching script interpreter paths in /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/actions/32/financial-payees.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/preferences/32/preferences-system-users.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/mimetypes/scalable/application-x-ms-wim.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/mimetypes/apps/wine.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-bopomofo-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-zhuyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-pinyin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-pinyin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-shuangpin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-shuangpin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-wbpy.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-light/status/16/fcitx-wubi-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-bopomofo-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-zhuyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-pinyin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-pinyin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-shuangpin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-shuangpin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-wbpy.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/status/16/fcitx-wubi-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/actions/32/financial-payees.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink-dark/preferences/32/preferences-system-users.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-bopomofo-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-zhuyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-rime-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-pinyin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-pinyin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-shuangpin-libpinyin-panel.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-shuangpin-panel.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-wbpy.svg points to a missing target /nix/store/c4s22qyhy5jimmag732ybmgsprfjc7qm-colloid-icon-theme-2024-02-28/share/icons/Colloid-pink/status/16/fcitx-wubi-panel.svg
ERROR: noBrokenSymlinks: found 18 dangling symlinks and 0 reflexive symlinks
```

```
auto-patchelf: 0 dependencies could not be satisfied
ERROR: noBrokenSymlinks: the symlink /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node/bin/npm points to a missing target /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node/lib/node_modules/npm/bin/npm-cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node/bin/npx points to a missing target /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node/lib/node_modules/npm/bin/npx-cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node_modules/.bin/electron points to a missing target /nix/store/98xd7r7znx13daimr0cbinpszdgni2m8-trilium-next-server-0.90.12/share/trilium-server/node_modules/electron/cli.js
ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
```

Btw, you gotta start tagging maintainers, or they won't see it.
@dotlambda @dit7ya @FliegendeWurst
