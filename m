From: "odinhb" <odinhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: skypeforlinux
Date: Thu, 30 Jan 2025 15:19:03 +0000
Message-ID: <378010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378010
X-GitHub-Login: odinhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix-env -iA nixpkgs.skypeforlinux`

### Can Hydra reproduce this build failure?

Hydra is giving me a 403 Forbidden??

### Link to Hydra build job

Hydra is giving me a 403 Forbidden??

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Parallel unsquashfs: Using 12 processors
137 inodes (2625 blocks) to write



created 137 files
created 55 directories
created 0 symlinks
created 0 devices
created 0 fifos
created 0 sockets
created 0 hardlinks
setting SOURCE_DATE_EPOCH to timestamp 1733847057 of file "squashfs-root/meta/gui/skypeforlinux.desktop"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: gappsWrapperArgsHook
@nix { "action": "setPhase", "phase": "gappsWrapperArgsHook" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/doc': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/doc/skypeforlinux': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/doc/skypeforlinux/NOTICE.txt': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/128x128': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/128x128/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/24x24': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/24x24/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/22x22': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/22x22/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/192x192': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/192x192/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/symbolic': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/symbolic/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/64x64': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/64x64/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/48x48': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/48x48/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/36x36': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/36x36/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/32x32': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/32x32/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/32x32/apps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/1024x1024': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/1024x1024/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/1024x1024/apps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/16x16': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/16x16/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/16x16/apps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/72x72': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/72x72/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/96x96': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/96x96/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/512x512': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/512x512/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/512x512/apps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/256x256': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/256x256/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/256x256/apps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/scalable': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/icons/hicolor/scalable/apps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/applications': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/applications/skypeforlinux-share.desktop': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/applications/skypeforlinux.desktop': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/kservices5': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/kservices5/ServiceMenus': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/kservices5/ServiceMenus/skypeforlinux.desktop': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/pixmaps': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/pixmaps/skypeforlinux.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/icudtl.dat': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/libEGL.so': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/libvk_swiftshader.so': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/chrome_100_percent.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/version': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/kn.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/mr.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/pt-BR.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/de.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/lt.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/cs.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/he.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/fil.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ko.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ms.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/hr.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/es.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/it.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/sv.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/tr.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/pt-PT.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/sk.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ro.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/sl.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/hu.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ml.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/sw.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ar.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ta.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ja.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/lv.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/am.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/uk.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/es-419.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/pl.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/gu.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/zh-TW.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/nb.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/bn.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/da.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/fr.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/el.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/en-GB.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/nl.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/th.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ru.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ca.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/bg.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/fa.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/et.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/te.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/vi.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/sr.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/ur.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/af.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/hi.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/fi.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/id.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/zh-CN.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/locales/en-US.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/chrome_200_percent.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/LICENSES.chromium.html': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/vk_swiftshader_icd.json': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/libffmpeg.so': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/snapshot_blob.bin': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/chrome_crashpad_handler': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/skypeforlinux': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/v8_context_snapshot.bin': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/chrome-sandbox': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-offlineTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-onlineTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-busyTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-offlineTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-awayTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-onlineUnreadTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-hiddenTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-donotdisturbUnreadTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-awayUnreadTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-onlineTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-donotdisturbUnreadTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-hiddenUnreadTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-onlineUnreadTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-donotdisturbTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-busyUnreadTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-awayUnreadTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-busyUnreadTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-awayTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-donotdisturbTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-hiddenTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-busyTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/linux/tray-hiddenUnreadTemplate.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-busyTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-busyUnreadTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-hiddenTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-awayTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-offlineTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-awayUnreadTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-donotdisturbTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-onlineUnreadTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-hiddenUnreadTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-donotdisturbUnreadTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/win/tray-onlineTemplate.ico': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-donotdisturb.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-online@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-donotdisturb@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-away.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-hidden@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-busy@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-hidden.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-online.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-busy.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/presence/dot-away@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-onlineTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-offlineTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-hiddenTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-donotdisturbTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-awayTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/images/tray/mac/tray-busyTemplate@2x.png': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/modules': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/modules/sharing-indicator.node': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/modules/slimcore.node': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/modules/electron_utility.node': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar.unpacked/modules/keytar.node': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/default_app.asar': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources/app.asar': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/resources.pak': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/libvulkan.so.1': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/share/skypeforlinux/libGLESv2.so': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/bin': Invalid argument
chmod: changing permissions of '/nix/store/p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202/bin/skypeforlinux': Invalid argument
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-1-liquorix-amd64, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(odin): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@mjoerg 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378010
