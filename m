From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunbun: 1.4.0 -> 1.5.0
Date: Wed, 30 Oct 2024 08:14:49 +0000
Message-ID: <352312.c2446131962@nixpkgs.nixlore.dev>
In-Reply-To: <352312@nixpkgs.nixlore.dev>
References: <352312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352312#issuecomment-2446131962
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on `x86_64-darwin` with:
```
error: linking with `/nix/store/b0435735h2jvry8qmkm9psjvgfnd3614-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/fpm7b4phrga7ia5xqp4lz52dv41sl5yg-rustc-1.81.0/lib/rustlib>
  = note: ld: library not found for -lobjc
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
