From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-studio: init at 0.1.27
Date: Wed, 11 Sep 2024 16:14:26 +0000
Message-ID: <338029.c2344099370@nixpkgs.nixlore.dev>
In-Reply-To: <338029@nixpkgs.nixlore.dev>
References: <338029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338029#issuecomment-2344099370
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build appears to be failing but I'm not sure what the cause is

```
error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/h7qvxg74vb13lfx5dh0r29ys30b4n26m-clang-wrapper-16.0.6/bin/cc" "-Oz" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "--target=x86_64-apple-darwin" "-mmacosx-version-min=10.12" "-static" "-I" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/sql-studio-0.1.27-vendor.tar.gz/aws-lc-sys/include" "-I" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/sql-studio-0.1.27-vendor.tar.gz/aws-lc-sys/generated-include" "-I" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/sql-studio-0.1.27-vendor.tar.gz/aws-lc-sys/aws-lc/include" "-I" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/sql-studio-0.1.27-vendor.tar.gz/aws-lc-sys/aws-lc/third_party/s2n-bignum/include" "-Wall" "-Wextra" "-std=c99" "-Wno-unused-parameter" "-DBORINGSSL_IMPLEMENTATION=1" "-DBORINGSSL_PREFIX=aws_lc_0_20_1" "-o" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/source/target/x86_64-apple-darwin/release/build/aws-lc-sys-8f116d9f0dce9597/out/2209bd8deaca18ce-bcm.o" "-c" "/private/tmp/nix-build-sql-studio-0.1.27.drv-0/sql-studio-0.1.27-vendor.tar.gz/aws-lc-sys/aws-lc/crypto/fipsmodule/bcm.c" with args cc did not execute successfully (status code exit status: 1).
```
