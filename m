From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Thu, 05 Jun 2025 21:18:45 +0000
Message-ID: <414062.c2946309848@nixpkgs.nixlore.dev>
In-Reply-To: <414062@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#issuecomment-2946309848
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh, 5.15.{1,2} doesn't build, should I revert again to 5.15.0 for the time being?:

```
> /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: cmake/external/qt/qt_static_plugins/kimageformats/CMakeFiles/external_qt_static_plugins_kimageformats_init.dir/./init.cpp.o: in function `_GLOBAL__sub_I_init.cpp':
       > init.cpp:(.text.startup+0x19): undefined reference to `qt_static_plugin_QAVIFPlugin()'
       > /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: init.cpp:(.text.startup+0x44): undefined reference to `qt_static_plugin_HEIFPlugin()'
       > /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: init.cpp:(.text.startup+0x6f): undefined reference to `qt_static_plugin_QJpegXLPlugin()'
       > collect2: error: ld returned 1 exit status
```
