From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.1.0 -> 0.1.1 + mark as broken on darwin
Date: Mon, 08 Jul 2024 08:43:21 +0000
Message-ID: <325469.c2213389203@nixpkgs.nixlore.dev>
In-Reply-To: <325469@nixpkgs.nixlore.dev>
References: <325469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325469#issuecomment-2213389203
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `darwin` with:
```
error: linking with `/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/bin:>
  = note: ld: framework not found MetalKit
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `wa` (lib test) due to 1 previous error
```
