From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve
Date: Thu, 18 Apr 2024 06:53:34 +0000
Message-ID: <304997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304997
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *davinci-resolve*

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/j215gk383lmzvrcwyp92l0rbs6w5galj-davinci-resolve-src.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1710842831 of file ./DaVinci_Resolve_18.6.6_Linux.run
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Uncompress DaVinci_Resolve_18.6.6_Linux.run of type 02 @ offset 193760

Write on output file failed because No space left on device

FATAL ERROR: writer: failed to write file /build/home/.cache/appimage-run/792fae885f94171d1d08999bee6d93afc782ba0fb2cf0627ce3d253dfd62fafd/libs/CanonLUTs/BT2020_CanonLog2-to-BT2020_WideDR_V1.bin
DaVinci_Resolve_18.6.6_Linux.run is now installed in /build/home/.cache/appimage-run/792fae885f94171d1d08999bee6d93afc782ba0fb2cf0627ce3d253dfd62fafd
/build/home/.cache/appimage-run/792fae885f94171d1d08999bee6d93afc782ba0fb2cf0627ce3d253dfd62fafd/installer: error while loading shared libraries: libQt5Widgets.so.5: cannot open shared object file: No such file or directory
Copying '/nix/store/d7bqw4gb6hncjx3rcizw6c0q3kb885fw-davinci-resolve.desktop/share/applications/davinci-resolve.desktop' into '/nix/store/x3wq9ml9bxfl4y42hilw54hfb94986vb-davinci-resolve-18.6.6/share/applications'
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/x3wq9ml9bxfl4y42hilw54hfb94986vb-davinci-resolve-18.6.6
checking for references to /build/ in /nix/store/x3wq9ml9bxfl4y42hilw54hfb94986vb-davinci-resolve-18.6.6...
patching script interpreter paths in /nix/store/x3wq9ml9bxfl4y42hilw54hfb94986vb-davinci-resolve-18.6.6
ln: failed to create symbolic link '/nix/store/x3wq9ml9bxfl4y42hilw54hfb94986vb-davinci-resolve-18.6.6/libs/libcrypt.so.1': No such file or directory
/nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@jshcmpbll @orivej

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/path/nixpkgs`
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304997
