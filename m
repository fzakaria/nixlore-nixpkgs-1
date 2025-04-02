From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1password-gui{,-beta} 8.10.70, 8.10.70-24.BETA
Date: Wed, 02 Apr 2025 03:43:42 +0000
Message-ID: <395369.c2771265402@nixpkgs.nixlore.dev>
In-Reply-To: <395369@nixpkgs.nixlore.dev>
References: <395369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395369#issuecomment-2771265402
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~nixpkgs% NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#_1password-gui
1password> Running phase: unpackPhase
1password> unpacking source archive /nix/store/hli9sig0ananc55a9v2ylwdg5c8fkly6-1password-8.10.70.x64.tar.gz
1password> source root is 1password-8.10.70.x64
1password> setting SOURCE_DATE_EPOCH to timestamp 1743447797 of file "1password-8.10.70.x64/after-remove.sh"
1password> Running phase: patchPhase
1password> Running phase: updateAutotoolsGnuConfigScriptsPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: installPhase
1password> substituteStream() in derivation 1password-8.10.70: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70/share/applications/1password.desktop')
1password> Running phase: gappsWrapperArgsHook
1password> Running phase: dropIconThemeCache
1password> Running phase: dropIconThemeCache
1password> Running phase: fixupPhase
1password> checking for references to /build/ in /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70...
1password> patching script interpreter paths in /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70
1password> /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70/share/1password/after-install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
1password> /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70/share/1password/after-remove.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
1password> stripping (with command strip and flags -S -p) in  /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70/bin
1password> rewriting symlink /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70/bin/op-ssh-sign to be relative to /nix/store/wly2hz7f8fsjhbg102kk7vxydy0z2l2w-1password-8.10.70
~nixpkgs% ./result/bin/1password --version
8.10.70


~nixpkgs% NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#_1password-gui-beta
1password> Running phase: unpackPhase
1password> unpacking source archive /nix/store/8d0bsa1j4y3wchxlpbwwiwfcgd82513h-1password-8.10.70-24.BETA.x64.tar.gz
1password> source root is 1password-8.10.70-24.BETA.x64
1password> setting SOURCE_DATE_EPOCH to timestamp 1742486556 of file "1password-8.10.70-24.BETA.x64/after-remove.sh"
1password> Running phase: patchPhase
1password> Running phase: updateAutotoolsGnuConfigScriptsPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: glibPreInstallPhase
1password> Running phase: installPhase
1password> substituteStream() in derivation 1password-8.10.70-24.BETA: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA/share/applications/1password.desktop')
1password> Running phase: gappsWrapperArgsHook
1password> Running phase: dropIconThemeCache
1password> Running phase: dropIconThemeCache
1password> Running phase: fixupPhase
1password> checking for references to /build/ in /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA...
1password> patching script interpreter paths in /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA
1password> /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA/share/1password/after-install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
1password> /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA/share/1password/after-remove.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
1password> stripping (with command strip and flags -S -p) in  /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA/bin
1password> rewriting symlink /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA/bin/op-ssh-sign to be relative to /nix/store/5dm4b45ng3jimsrg1fpw3ivnq6lymwd9-1password-8.10.70-24.BETA
~nixpkgs% ./result/bin/1password --version
8.10.70-24.BETA
```
