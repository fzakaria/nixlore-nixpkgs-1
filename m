From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Tue, 12 Nov 2024 21:52:46 +0000
Message-ID: <355532.c2471659216@nixpkgs.nixlore.dev>
In-Reply-To: <355532@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#issuecomment-2471659216
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideas on where to put a test for this welcome. I'm thinking it would be nice to have an assertion somewhere that checks `clang.cc == pkgsStatic.pkgsLLVM.stdenv.cc.cc == pkgsCross.aarch64-multiplatform.pkgsLLVM.stdenv.cc.cc` but I'm not sure of an appropriate place to put it.
