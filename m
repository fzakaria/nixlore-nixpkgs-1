From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.46.3 -> 2.0.0, deno_1: init at 1.46.3
Date: Wed, 09 Oct 2024 18:05:09 +0000
Message-ID: <347484.c2402962091@nixpkgs.nixlore.dev>
In-Reply-To: <347484@nixpkgs.nixlore.dev>
References: <347484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347484#issuecomment-2402962091
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fabian@fabian-desktop ~/D/O/n/main (main)> ls -1 pkgs/by-name/*/*/*/*.nix
pkgs/by-name/au/autoprefixer/tests/simple-execution.nix
pkgs/by-name/ch/changelog-d/tests/basic.nix
pkgs/by-name/cr/criterion/tests/001-version.nix
pkgs/by-name/cu/cue/tests/001-all-good.nix
pkgs/by-name/de/deno/tests/default.nix
pkgs/by-name/do/doctoc/test-generates-valid-markdown/default.nix
pkgs/by-name/el/elvish/tests/expect-version.nix
pkgs/by-name/fa/fastjar/tests/version-fastjar.nix
pkgs/by-name/fa/fastjar/tests/version-grepjar.nix
pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
pkgs/by-name/gn/gnome-bluetooth/1.0/default.nix
pkgs/by-name/gn/gnome-settings-daemon/43/default.nix
pkgs/by-name/ha/haunt/tests/001-test-version.nix
pkgs/by-name/im/implot/demos/default.nix
pkgs/by-name/in/inja/simple-cmake-test/default.nix
pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix
pkgs/by-name/in/installShellFiles/tests/install-bin.nix
pkgs/by-name/in/installShellFiles/tests/install-completion-cmd.nix
pkgs/by-name/in/installShellFiles/tests/install-completion-fifo.nix
pkgs/by-name/in/installShellFiles/tests/install-completion-inference.nix
pkgs/by-name/in/installShellFiles/tests/install-completion-name.nix
pkgs/by-name/in/installShellFiles/tests/install-completion-output.nix
pkgs/by-name/in/installShellFiles/tests/install-completion.nix
pkgs/by-name/in/installShellFiles/tests/install-manpage-outputs.nix
pkgs/by-name/in/installShellFiles/tests/install-manpage.nix
pkgs/by-name/is/isabelle/components/default.nix
pkgs/by-name/is/isabelle/components/isabelle-linter.nix
pkgs/by-name/ki/kikit/solidpython/default.nix
pkgs/by-name/ma/maturin/pyo3-test/default.nix
pkgs/by-name/mi/micro/tests/version.nix
pkgs/by-name/mu/mutter/43/default.nix
pkgs/by-name/na/nanopb/test-message-with-annotations/default.nix
pkgs/by-name/na/nanopb/test-message-with-options/default.nix
pkgs/by-name/na/nanopb/test-simple-proto2/default.nix
pkgs/by-name/na/nanopb/test-simple-proto3/default.nix
pkgs/by-name/ne/needle/nix/default.nix
pkgs/by-name/np/npiet/tests/default.nix
pkgs/by-name/np/npiet/tests/run-test.nix
pkgs/by-name/pr/pretalx/plugins/downstream.nix
pkgs/by-name/pr/pretalx/plugins/media-ccc-de.nix
pkgs/by-name/pr/pretalx/plugins/pages.nix
pkgs/by-name/pr/pretalx/plugins/public-voting.nix
pkgs/by-name/pr/pretalx/plugins/venueless.nix
pkgs/by-name/pr/pretalx/plugins/vimeo.nix
pkgs/by-name/pr/pretalx/plugins/youtube.nix
pkgs/by-name/pr/pretix/plugins/default.nix
pkgs/by-name/pr/pretix/plugins/pages.nix
pkgs/by-name/pr/pretix/plugins/passbook.nix
pkgs/by-name/pr/pretix/plugins/reluctant-stripe.nix
pkgs/by-name/pr/pretix/plugins/stretchgoals.nix
pkgs/by-name/pr/pretix/plugins/zugferd.nix
pkgs/by-name/sa/sanjuuni/tests/run-on-nixos-artwork.nix
pkgs/by-name/sp/spigot/tests/approximation.nix
pkgs/by-name/uc/ucg/tests/simple.nix
pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
pkgs/by-name/wi/windowmaker/dockapps/default.nix
pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
pkgs/by-name/xu/xunit-viewer/test/example.nix
pkgs/by-name/zc/zchunk/tests/version.nix
fabian@fabian-desktop ~/D/O/n/main (main)> rg "by-name.*\{ \}" pkgs/top-level/all-packages.nix 
2135:  forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
3132:  authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
7941:  gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
8651:  incus-lts = callPackage ../by-name/in/incus/lts.nix { };
10792:  sshd-openpgp-auth = callPackage ../by-name/ss/ssh-openpgp-auth/daemon.nix { };
19391:  vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
23415:  valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
23868:  hareHook = callPackage ../by-name/ha/hare/hook.nix { };
35641:  gnome-bluetooth_1_0 = callPackage ../by-name/gn/gnome-bluetooth/1.0 { };
35645:  gnome-session-ctl = callPackage ../by-name/gn/gnome-session/ctl.nix { };
35648:  gnome-settings-daemon43 = callPackage ../by-name/gn/gnome-settings-daemon/43 { };
35679:  mutter43 = callPackage ../by-name/mu/mutter/43 { };
36479:  isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
```

Pattern of calling by-name sub-packages/versions seems already in use
