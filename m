From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Mon, 21 Oct 2024 16:25:32 +0000
Message-ID: <350098.c2427151693@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#issuecomment-2427151693
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build on linux, but the rust binary fails to compile on darwin:
```
error: linking with `/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib>
  = note: ld: library not found for -lIOReport
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
