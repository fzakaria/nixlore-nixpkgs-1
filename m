From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.9.0 -> 2024.11.0
Date: Sat, 23 Nov 2024 00:02:59 +0000
Message-ID: <350601.c2495120201@nixpkgs.nixlore.dev>
In-Reply-To: <350601@nixpkgs.nixlore.dev>
References: <350601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350601#issuecomment-2495120201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build fails with
```
npm error ld: warning: dylib (/nix/store/lzzd5jgybnpfj86xkcpnd54xgwc4m457-libcxx-16.0.6/lib/libc++.dylib) was built for newer macOS version (11.0) than being linked (10.7)
npm error ld: warning: object file (Release/obj.target/validation/src/validation.o) was built for newer macOS version (11.0) than being linked (10.7)
npm error fatal error: /nix/store/82ap3f2iqvb2ysjhqkd95k8h9r3y12f6-cctools-1010.6/bin/lipo: /private/tmp/nix-build-bitwarden-cli-2024.11.0.drv-0/validation-f7f5b1/validation-x86_64.out and /private/tmp/nix-build-bitwarden-cli-2024.11.0.drv-0/validation-38c91b/validation-arm64.out have the same architectures (arm64) and can't be in the same fat output file
```
