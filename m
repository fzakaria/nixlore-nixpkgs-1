From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghostty | error while loading shared libraries: libappstream.so.5
Date: Sat, 28 Dec 2024 07:07:50 +0000
Message-ID: <368742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368742
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *ghostty*

## Build log

Build Log
```
ghostty> Using versionCheckHook
ghostty> Running phase: unpackPhase
ghostty> unpacking source archive /nix/store/glwxh7ircyd1hzksxpz8yw3a0ch41ym3-source
ghostty> source root is source
ghostty> Running phase: patchPhase
ghostty> Running phase: updateAutotoolsGnuConfigScriptsPhase
ghostty> Running phase: configurePhase
ghostty> no configure script, doing nothing
ghostty> Running phase: buildPhase
ghostty> zig build flags: -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0 -Dversion-string=1.0.0 -Dapp-runtime=gtk -Dfont-backend=fontconfig_freetype -Dgtk-adwaita=true -Drenderer=opengl -fsys=glslang --search-prefix /nix/store/4nag25dah73pdnz3pb6nii9ly2fwvshc-glslang-15.0.0
ghostty> buildPhase completed in 1 minutes 41 seconds
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: installPhase
ghostty> zig install flags: -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0 -Dversion-string=1.0.0 -Dapp-runtime=gtk -Dfont-backend=fontconfig_freetype -Dgtk-adwaita=true -Drenderer=opengl -fsys=glslang --search-prefix /nix/store/4nag25dah73pdnz3pb6nii9ly2fwvshc-glslang-15.0.0 --prefix /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> Moving /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/share/terminfo to /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo/share/terminfo
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: gappsWrapperArgsHook
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: fixupPhase
ghostty> Moving /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/share/man to /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man/share/man
ghostty> Wrapping program '/nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty'
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> shrinking /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty
ghostty> shrinking /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/.ghostty-wrapped
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0...
ghostty> patching script interpreter paths in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> stripping (with command strip and flags -S -p) in  /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man...
ghostty> gzipping man pages under /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man/share/man/
ghostty> patching script interpreter paths in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo...
ghostty> patching script interpreter paths in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo
ghostty> Running phase: installCheckPhase
ghostty> Executing versionCheckPhase
ghostty> Did not find version 1.0.0 in the output of the command /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty --version
ghostty> ghostty: error while loading shared libraries: libappstream.so.5: cannot open shared object file: No such file or directory
error: builder for '/nix/store/crmzr07hygrqszpqjh5yalbzkdgzhwq6-ghostty-1.0.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/v9xn9wpgvzblj37prrckrld981d34ykn-ghostty.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7hx97klx0dcdh48xkn9f29ihdawhi25w-ghostty-fish-completions.drv' failed to build
```
## Additional context

1. This happens with ghostty flake https://github.com/ghostty-org/ghostty/blob/main/flake.nix too
2. I'm building this on Ubuntu 24.04 but it shouldn't matter
3. I tried with different gtk/libadwaita versions with similar results. I don't this this problem with any other package that may be using gtk/libadwaita.
4. running locate on my system
```
$ locate libappstream.so.5
/home/arathunku/.local/share/flatpak/runtime/org.freedesktop.Platform/x86_64/24.08/fe5c0ca6b765a89629a24cedce80c20b7d15918e5bae4f35c8f698f4f85c8ecf/files/lib/x86_64-linux-gnu/libappstream.so.5
/home/arathunku/.local/share/flatpak/runtime/org.gnome.Platform/x86_64/47/06c7c4463b7ee8ef28c508d9be695e92d8fc1f25957ef1bd891cd7d0da5e17da/files/lib/x86_64-linux-gnu/libappstream.so.5
/nix/store/2hmdm5mpw5qnyhdnajdw24pklvnicpxr-appstream-1.0.2/lib/libappstream.so.5
/nix/store/alg65m66p9rfmxmpbrhfilvcm7a5wpds-appstream-1.0.3/lib/libappstream.so.5
/nix/store/dlpl8wly82jsc26k45dysl6b4cn74mfw-appstream-1.0.3/lib/libappstream.so.5
/nix/store/dqf6518nclr3a1b9ffr88ligwkkcq9m9-appstream-1.0.3/lib/libappstream.so.5
/nix/store/fvnnifpq6d96gdgqzzmx5c2dc6gjqhgx-appstream-1.0.2/lib/libappstream.so.5
/nix/store/lrgxla7b3pspx47fb6868di7p2lpszl0-appstream-1.0.3/lib/libappstream.so.5
/nix/store/m7skd61h5dn0sj6jd148rxmpnva6fswf-appstream-1.0.3/lib/libappstream.so.5
/nix/store/q4mpgrfcr7a8i2n2cyzimmlkx5z50jj7-appstream-1.0.3/lib/libappstream.so.5
/nix/store/qglris234ibzsa0crqmi3zldgjsa8i0j-appstream-1.0.3/lib/libappstream.so.5
/usr/lib/x86_64-linux-gnu/libappstream.so.5
/var/lib/flatpak/runtime/org.gnome.Platform/x86_64/47/5dbd45c448db6ab4a340bcd735ecc05cff6529ee6c0dd77ed47574c57508e13f/files/lib/x86_64-linux-gnu/libappstream.so.5
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(arathunku): `"home-manager, nixpkgs, nixpkgs-stable-22.05"`
 - nixpkgs: `/home/arathunku/.nix-defexpr/channels/nixpkgs`
```
## Notify maintainers

@jcollie @pluiedev

Pinging here but I'm afraid the issues might be somewhere in gtk/libadwaita?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368742
