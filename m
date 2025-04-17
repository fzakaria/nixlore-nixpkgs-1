From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: Backport patch to fix qmlsc crash on "if + for"
Date: Thu, 17 Apr 2025 05:14:36 +0000
Message-ID: <398296.c2811764630@nixpkgs.nixlore.dev>
In-Reply-To: <398296@nixpkgs.nixlore.dev>
References: <398296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398296#issuecomment-2811764630
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we even have anything that cares about qmlsc?

https://hydra.nixos.org/build/294947234

```
[ 93%] Built target dde-apps
make[2]: *** [panels/dock/CMakeFiles/dock-plugin.dir/build.make:134: panels/dock/.rcc/qmlcache/dock-plugin_OverflowContainer_qml.cpp] Segmentation fault (core dumped)
make[1]: *** [CMakeFiles/Makefile2:4397: panels/dock/CMakeFiles/dock-plugin.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
