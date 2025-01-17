From: "rafalb8" <rafalb8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud not loading with MANGOHUD=1 environment variable
Date: Fri, 17 Jan 2025 10:01:26 +0000
Message-ID: <372906.c2597865184@nixpkgs.nixlore.dev>
In-Reply-To: <372906@nixpkgs.nixlore.dev>
References: <372906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372906#issuecomment-2597865184
X-GitHub-Login: rafalb8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau Yes, I'm using mangohud from unstable channel and rest of the system is on stable.
```sh
LD_DEBUG=libs MANGOHUD=1 vkgears 2>&1 | grep error
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: __malloc_hook (fatal)
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: __realloc_hook (fatal)
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: __free_hook (fatal)
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: __memalign_hook (fatal)
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: ErrorF (fatal)
      7231:	/nix/store/ybjcla5bhj8g1y84998pn4a2drfxybkv-gcc-13.3.0-lib/lib/libstdc++.so.6: error: version lookup error: version `CXXABI_1.3.15' not found (required by /nix/store/izliy5ycacnyh940mvsjd48m448wp6cb-spdlog-1.14.1/lib/libspdlog.so.1.14) (fatal)
      7231:	/nix/store/crg433v9r6cb68a9d08i7whm3hh3vf62-nvidia-x11-565.77-6.12.8/lib/libnvidia-glcore.so.565.77: error: symbol lookup error: undefined symbol: dbus_get (fatal)
      7231:	/nix/store/141m63y55hh07jcry2lk5w2x5x5bg0b0-mesa-24.2.6-drivers/lib/libVkLayer_MESA_device_select.so: error: symbol lookup error: undefined symbol: vkGetDeviceProcAddr (fatal)
```

I also tried it on stable and it works properly.
Thanks.
