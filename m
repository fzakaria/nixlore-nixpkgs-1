From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.50 -> 0.4.51
Date: Wed, 28 May 2025 08:44:25 +0000
Message-ID: <411642.c2915484092@nixpkgs.nixlore.dev>
In-Reply-To: <411642@nixpkgs.nixlore.dev>
References: <411642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411642#issuecomment-2915484092
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411642`
Commit: `0e784416ad7efbe050d49b54b37a7b42f84de6a4`

---
### `x86_64-linux`

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 8 packages failed to build:

- hydra
- hydra.doc
- nixStatic
- nixStatic.debug
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- tests.devShellTools.nixos

  :white_check_mark: 349 packages built:

- aba
- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- catppuccin-sddm
- celeste
- chirpstack-concentratord
- colmena
- common-updater-scripts
- cosmic-applets
- cosmic-applibrary
- cosmic-bg
- cosmic-comp
- cosmic-comp.debug
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-launcher
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- crate2nix
- devenv
- disko
- dogdns
- dogdns.man
- dub-to-nix
- dydisnix
- examine
- find-billy
- forecast
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- just
- just.doc
- just.man
- kabeljau
- kcl
- libcosmicAppHook
- libnixxml
- lix (lixPackageSets.lix_2_91.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_91.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_91.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_91.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_91.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_91.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_93.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_93.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist)
- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.debug
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_91.colmena)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_91.nix-direnv)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_91.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_91.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_91.nix-fast-build.dist)
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.lix.debug
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook
- mdbook-cmdrun
- mlv-app
- nickel
- nickel.nls
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python312Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python312Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python312Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.nix_2_24
- nixVersions.nix_2_24.debug
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man
- nixVersions.nix_2_26
- nixVersions.nix_2_26.dev
- nixVersions.nix_2_26.doc
- nixVersions.nix_2_26.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixt
- nixt.dev
- nixtract
- nls
- node2nix
- npins
- nps
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- oboete
- omnix
- onagre
- pop-launcher
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nix-prefetch-github
- python313Packages.nix-prefetch-github.dist
- python313Packages.nix-prefetch-github.man
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- quick-webapps
- ragenix
- rofi-games
- sbomnix
- sbomnix.dist
- ssh-openpgp-auth
- sshd-openpgp-auth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- tasks
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug
- zon2nix

---

Error logs: `x86_64-linux`

hydra
<pre>1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (24)
yath exited with 256

Summary of Failures:

2/2 testsuite  FAIL           339.18s   (exit status 255 or signal 127 SIGinvalid)

Ok:                 1
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

nixStatic
<pre>checking for references to /build/ in /nix/store/k4agdrb08lhrjy6c8rk6ri7d8k9v6x5y-nix-static-x86_64-unknown-linux-musl-2.28.3...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/k4agdrb08lhrjy6c8rk6ri7d8k9v6x5y-nix-static-x86_64-unknown-linux-musl-2.28.3
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/k4agdrb08lhrjy6c8rk6ri7d8k9v6x5y-nix-static-x86_64-unknown-linux-musl-2.28.3/lib /nix/store/k4agdrb08lhrjy6c8rk6ri7d8k9v6x5y-nix-static-x86_64-unknown-linux-musl-2.28.3/libexec /nix/store/k4agdrb08lhrjy6c8rk6ri7d8k9v6x5y-nix-static-x86_64-unknown-linux-musl-2.28.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qkzwmiv4vz4xb113d1cl29fywkg11f35-nix-static-x86_64-unknown-linux-musl-2.28.3-dev
checking for references to /build/ in /nix/store/qkzwmiv4vz4xb113d1cl29fywkg11f35-nix-static-x86_64-unknown-linux-musl-2.28.3-dev...
patching script interpreter paths in /nix/store/qkzwmiv4vz4xb113d1cl29fywkg11f35-nix-static-x86_64-unknown-linux-musl-2.28.3-dev
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/qkzwmiv4vz4xb113d1cl29fywkg11f35-nix-static-x86_64-unknown-linux-musl-2.28.3-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/7hglzv13wkpzvascqybqqksdqzaz7vm7-nix-static-x86_64-unknown-linux-musl-2.28.3-doc
checking for references to /build/ in /nix/store/7hglzv13wkpzvascqybqqksdqzaz7vm7-nix-static-x86_64-unknown-linux-musl-2.28.3-doc...
patching script interpreter paths in /nix/store/7hglzv13wkpzvascqybqqksdqzaz7vm7-nix-static-x86_64-unknown-linux-musl-2.28.3-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/v5zfkk007w83vg7q3wr60n3b651d5k67-nix-static-x86_64-unknown-linux-musl-2.28.3-debug
checking for references to /build/ in /nix/store/v5zfkk007w83vg7q3wr60n3b651d5k67-nix-static-x86_64-unknown-linux-musl-2.28.3-debug...
patching script interpreter paths in /nix/store/v5zfkk007w83vg7q3wr60n3b651d5k67-nix-static-x86_64-unknown-linux-musl-2.28.3-debug
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/v5zfkk007w83vg7q3wr60n3b651d5k67-nix-static-x86_64-unknown-linux-musl-2.28.3-debug/lib</pre>

tests.devShellTools.nixos
<pre>docker # Creating layer 6 from paths: ['/nix/store/8syylmkvnn7lg2nar9fddpp5izb4gh56-attr-2.5.2']
docker # Creating layer 7 from paths: ['/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib']
docker # Creating layer 8 from paths: ['/nix/store/3mi59bgj22xx29dyss7jhmx3sgznd85m-acl-2.3.2']
docker # Creating layer 9 from paths: ['/nix/store/nzg6zqsijbv7yc95wlfcdswx6bg69srq-gmp-with-cxx-6.3.0']
docker # Creating layer 10 from paths: ['/nix/store/303islqk386z1w2g1ngvxnkl4glfpgrs-glibc-2.40-66-bin']
docker # Creating layer 11 from paths: ['/nix/store/dwwc14ppzkl0yphcgsz25xvi24c9d1zm-gmp-6.3.0']
docker # Creating layer 12 from paths: ['/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37']
docker # Creating layer 13 from paths: ['/nix/store/srby6wmvg7dp454pwb6qvaxdiri38sc1-zlib-1.3.1']
docker # Creating layer 14 from paths: ['/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7']
docker # Creating layer 15 from paths: ['/nix/store/hxrjrzngydk24ah8b5n8cl777n39y08b-linux-headers-6.12.7']
docker # Creating layer 16 from paths: ['/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev']
docker # Creating layer 17 from paths: ['/nix/store/n52k1dccv0mipz1s4gkk45x64cmmcvrf-mpfr-4.2.2']
docker # Creating layer 18 from paths: ['/nix/store/a9c6rz5183psp30q1nhkakis6ab4km4b-pcre2-10.44']
docker # Creating layer 19 from paths: ['/nix/store/974a51073v6cb7cr5j0dazanxzmk9bxg-binutils-2.44-lib']
docker # Creating layer 20 from paths: ['/nix/store/p9k7bd23v5yvmap9594f9x7hpvacdh32-expand-response-params']
docker # Creating layer 21 from paths: ['/nix/store/vfmnmqsnfiiqmphy7ffh2zqynsxfck1q-ncurses-6.5']
timeout reached; test terminating...
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12)
Terminated</pre>
