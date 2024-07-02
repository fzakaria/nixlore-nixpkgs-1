From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Tue, 02 Jul 2024 13:15:27 +0000
Message-ID: <291282.r2153773158@nixpkgs.nixlore.dev>
In-Reply-To: <291282@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#pullrequestreview-2153773158
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on `aarch64-darwin`.

```log
  /nix/store/zff92xgyq9qd8rr6b5g5yjf15daji5qs-libunistring-1.2/lib/libunistring.5.dylib -compatibility_version 7 -current_version 7.0 -Wl,-single_module
       > ld: framework not found CoreServices
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[3]: *** [Makefile:5689: libunistring.la] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-libunistring-1.2.drv-0/libunistring-1.2/lib'
       > make[2]: *** [Makefile:4907: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-libunistring-1.2.drv-0/libunistring-1.2/lib'
       > make[1]: *** [Makefile:2303: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libunistring-1.2.drv-0/libunistring-1.2'
       > make: *** [Makefile:2231: all] Error 2
       For full logs, run 'nix log /nix/store/yalsk8lqvxxzb0yi9l4893pr984ang15-libunistring-1.2.drv'.
```
