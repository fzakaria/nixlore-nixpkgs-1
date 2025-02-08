From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: 14.0.4 -> 14.0.5
Date: Sat, 08 Feb 2025 22:27:50 +0000
Message-ID: <380471.r2604061465@nixpkgs.nixlore.dev>
In-Reply-To: <380471@nixpkgs.nixlore.dev>
References: <380471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380471#pullrequestreview-2604061465
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 380471` failed for me:

```
error: builder for '/nix/store/jfzcghlq174xlxj47bac3z0b49la664c-mullvad-browser-14.0.5.drv' failed with exit code 1;
       last 25 log lines:
       > setting RPATH to: /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser
       > searching for dependencies of /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/libmozgtk.so
       >     libgtk-3.so.0 -> found: /nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib
       >     libgdk-3.so.0 -> found: /nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib
       > setting RPATH to: /nix/store/qbaqmm44k3dlrklaz9bml687jkqwsd6j-gtk+3-3.24.43/lib
       > searching for dependencies of /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/liblgpllibs.so
       >     libstdc++.so.6 -> found: /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/libstdc++
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/libstdc++:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > searching for dependencies of /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/libstdc++/libstdc++.so.6.0.28
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > searching for dependencies of /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/libstdc++/libstdc++.so.6
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > auto-patchelf: 0 dependencies could not be satisfied
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/icons/hicolor/128x128/apps/mullvad-browser.png to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/icons/hicolor/48x48/apps/mullvad-browser.png to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/icons/hicolor/32x32/apps/mullvad-browser.png to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/icons/hicolor/16x16/apps/mullvad-browser.png to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/icons/hicolor/64x64/apps/mullvad-browser.png to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > the symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/doc/mullvad-browser is broken, it points to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/Data/Docs (which is missing)
       > rewriting symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/doc/mullvad-browser to be relative to /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5
       > ERROR: noBrokenSymlinks: the symlink /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/doc/mullvad-browser points to a missing target /nix/store/khwc6k23mmi2b5zl56s612wnknkfg013-mullvad-browser-14.0.5/share/mullvad-browser/Data/Docs
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/jfzcghlq174xlxj47bac3z0b49la664c-mullvad-browser-14.0.5.drv'.
error: 1 dependencies of derivation '/nix/store/ah4rn2wnjyv06rgf391qbqp3332190a0-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/380471

--------- Report for 'x86_64-linux' ---------
1 package failed to build:
mullvad-browser
```
