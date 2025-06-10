From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Tue, 10 Jun 2025 02:00:36 +0000
Message-ID: <347095.c2957472336@nixpkgs.nixlore.dev>
In-Reply-To: <347095@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#issuecomment-2957472336
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been fixed at some point?
```
$ nix-build -A pkgsCross.aarch64-android-prebuilt.zlib
/nix/store/lil16v8idn87r2spqhgd1pgbf18296rc-zlib-aarch64-unknown-linux-android-1.3.1

$ nix-build -A pkgsCross.aarch64-android-prebuilt.hello 
/nix/store/n7fp8cwjq9g1grs7lvw9l6rha6lv8xba-hello-aarch64-unknown-linux-android-2.12.2
```
