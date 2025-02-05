From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.171.6 -> 0.172.8
Date: Wed, 05 Feb 2025 23:04:37 +0000
Message-ID: <379683.c2638230740@nixpkgs.nixlore.dev>
In-Reply-To: <379683@nixpkgs.nixlore.dev>
References: <379683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379683#issuecomment-2638230740
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't build on `aarch64-darwin`:
> 
> ```
>    Compiling simplelog v0.12.2
> error: linking with `/nix/store/x25662zlrvzy1aavv8y5vrk40bj8c8hr-clang-wrapper-19.1.6/bin/cc` failed: exit status: 1
>   |
>   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/rdblg20d4vd83fky22d316ibapqyq2sz-ru>
>   = note: ld: warning: directory not found for option '-L/nix/store/bnkwdvj26n4gaarzc320v7gzz2qvyjkr-livekit-libwebrtc-m114-dev/lib'
>           ld: library not found for -lwebrtc
>           clang: error: linker command failed with exit code 1 (use -v to see invocation)
> ```

I'll investigate tomorrow, unless @WeetHet manages to have a look before me :)
