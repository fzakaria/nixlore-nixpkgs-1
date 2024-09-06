From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Fri, 06 Sep 2024 20:17:07 +0000
Message-ID: <339117.c2334749523@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2334749523
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test `buildVimPlugin`:
@ofborg build spacevim

Test `autoreconfHook`:
@ofborg build voms
@ofborg build dasher

Test `gimpPlugins`:
@ofborg build gimpPlugins

I'm unsure how to test the `pkgs/build-support/coq/default.nix` changes. Ping @CohenCyril

I'm unsure how to test the `makeDarwinBundle` changes. Ping @hexagonal-sun

I'm unsure how to test `releaseTools`. Ping @edolstra

Test `hareHook`:
@ofborg build bonsai
@ofborg build haredo

I'm unsure how to test the setup hook of `gnustep-make`. Ping @ashalkhakov @matthewbauer @2xsaiko

Test `xfce4.setupHook`
@ofborg build xfce.xfce4-i3-workspaces-plugin

Test `dotnet-sdk-setup-hook.sh`:
@ofborg build nbxplorer

Test `writeRequiredOctavePackagesHooks`:
@ofborg build octavePackages.audio

Test `pytestCheckHook`:
@ofborg build python3Packages.six

Test `pytest-forked`'s setup hook:
@ofborg build python3Packages.httplib2

Test `pytest-xdist`'s setup hook:
@ofborg build python3Packages.quodlibet

Test `pytest_7`'s setup hook:
@ofborg build python3Packages.graphviz

Test the setup hook of pytest for Python 2 (PyPy is still supporting Python2, and will continue to support it):
@ofborg build pypy2Packages.six

Test `glib`'s setup hook.
@ofborg build image-roll

Test `liquidfun`:
@ofborg build liquidfun

I'm unsure how to test the changes in `qtbase-setup-hook.sh` `qmake-hook.sh` for Qt 5 and 6. Ping @ttuegel

I'm unsure how to test the changes in `pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.sh`. Ping @graham33
