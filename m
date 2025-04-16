From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 16 Apr 2025 20:01:58 +0000
Message-ID: <367695.c2810628621@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2810628621
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ergh, zluda is broken again:
>
> ```
> error: builder for '/nix/store/xgrg5navl2lcs6mjkpym2539svafx859-zluda-4-unstable-2025-01-28.drv' failed with exit code 101;
>        last 25 log lines:
>        >
>        >
>        >     No build type selected.  You need to pass -DCMAKE_BUILD_TYPE=<type> in
>        >     order to configure LLVM.
>        >
>        >     Available options are:
>        >
>        >       * -DCMAKE_BUILD_TYPE=Release - For an optimized build with no assertions or debug info.
>        >       * -DCMAKE_BUILD_TYPE=Debug - For an unoptimized build with assertions and debug info.
>        >       * -DCMAKE_BUILD_TYPE=RelWithDebInfo - For an optimized build with no assertions but with debug info.
>        >       * -DCMAKE_BUILD_TYPE=MinSizeRel - For a build optimized for size instead of speed.
>        >
>        >     Learn more about these options in our documentation at
>        >     https://llvm.org/docs/CMake.html#cmake-build-type
>        >
>        >
>        >
>        >
>        >   thread 'main' panicked at /build/zluda-4-unstable-2025-01-28-vendor/cmake-0.1.51/src/lib.rs:1100:5:
>        >
>        >   command did not execute successfully, got: exit status: 1
>        >
>        >   build script failed, must exit now
>        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>        > warning: build failed, waiting for other jobs to finish...
>        For full logs, run 'nix log /nix/store/xgrg5navl2lcs6mjkpym2539svafx859-zluda-4-unstable-2025-01-28.drv'.
> ```
Are you on `nixos-unstable-small`?
It is not yet on `nixos-unstable`.
