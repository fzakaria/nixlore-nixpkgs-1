From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Tue, 30 Jan 2024 03:02:07 +0000
Message-ID: <284804.c1915988730@nixpkgs.nixlore.dev>
In-Reply-To: <284804@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#issuecomment-1915988730
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  /private/tmp/nix-build-paper-plane-0.1.0-beta.5.drv-0/tfacd-0/gettext/libtextstyle/lib/obstack.c:351:31: error: incompatible function pointer types initializing 'void (*)(void) __attribute__((noreturn))' with an expression of type 'void (void)' [-Wincompatible-function-pointer-types]
  __attribute_noreturn__ void (*obstack_alloc_failed_handler) (void)
                                ^
  1 error generated.
  make[5]: *** [Makefile:2448: obstack.lo] Error 1
  make[5]: *** Waiting for unfinished jobs....
  make[4]: *** [Makefile:2157: all] Error 2
  make[3]: *** [Makefile:1786: all-recursive] Error 1
  make[2]: *** [Makefile:1714: all] Error 2
  make[1]: *** [Makefile:403: all-recursive] Error 1
  make: *** [Makefile:359: all] Error 2
  thread 'main' panicked at /private/tmp/nix-build-paper-plane-0.1.0-beta.5.drv-0/cargo-vendor-dir/gettext-sys-0.21.3/build.rs:300:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
```

It seems to be gettext-sys, but I'm not sure why
