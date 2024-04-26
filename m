From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.3.1 -> 0.4.0
Date: Fri, 26 Apr 2024 08:01:27 +0000
Message-ID: <306918.c2078843665@nixpkgs.nixlore.dev>
In-Reply-To: <306918@nixpkgs.nixlore.dev>
References: <306918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306918#issuecomment-2078843665
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on `x86_64-darwin` with:
```
   ...
   Compiling lapce v0.4.0 (/private/tmp/nix-build-lapce-0.4.0.drv-1/source)
error: linking with `/nix/store/cx6fs6pkpn3iacbygpy2r0kj45qvay7n-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/3xpcx4gyjh4qgm78f75ybw6w6ijn8qfx-rustc-1.77.1/lib/rustlib/x86_64-apple-darwin/bin:/>
  = note: Undefined symbols for architecture x86_64:
            "_NSPasteboardTypeFileURL", referenced from:
                objc::rc::autorelease::autoreleasepool::h503171c6c210163d in libcopypasta-d11428c364fbae8a.rlib(copypasta-d11428c364fbae8a.copypasta.91d208312f6a166b-cgu.1.rcgu.o)
          ld: symbol(s) not found for architecture x86_64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `lapce` (bin "lapce") due to 1 previous error
```
