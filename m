From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Sat, 03 Aug 2024 19:43:57 +0000
Message-ID: <330048.c2267115754@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2267115754
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash mismatch building `pkgsLLVM.linux` on `x86_64-linux`:
```
error: hash mismatch in fixed-output derivation '/nix/store/rb0j2hwjyna7ynqzi97x983dhk9dx46q-t.mbox.gz.drv':
         specified: sha256-DVC9hZ5n+vyS0jroygN2tCAHPPiL+oGbezxdm2yM6s8=
            got:    sha256-Am8ayonHRhrWTqx0L8TEWw1VPQmSU57S7mjKFTn9Nu4=
error: 1 dependencies of derivation '/nix/store/fkxpmlzg3sjpl56z3sich2dscywr50vn-linux-x86_64-unknown-linux-gnu-6.6.42.drv' failed to build
```
