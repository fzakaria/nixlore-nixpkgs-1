From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 139.0.4 -> 140.0; 128.11.0esr -> 128.12.0esr
Date: Mon, 23 Jun 2025 17:22:19 +0000
Message-ID: <419290.c2997270617@nixpkgs.nixlore.dev>
In-Reply-To: <419290@nixpkgs.nixlore.dev>
References: <419290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419290#issuecomment-2997270617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter Breaks firefox-esr-128-unwrapped on aarch64-darwin.
```
error[E0412]: cannot find type `_Allocator` in this scope
  --> /private/tmp/nix-build-firefox-unwrapped-128.12.0esr.drv-0/firefox-128.12.0/objdir/aarch64-apple-darwin/release/build/style-1045c2d8d8b1855e/out/gecko/structs.rs:20:1948892
   |
20 | ...UnionField < * mut root :: std :: __1 :: vector < _Allocator > > , pub bindgen_union_field : u64 , pub _phantom_0 : :: std :: marker :...
   |                                                      ^^^^^^^^^^ not found in this scope
   |
help: you might be missing a type parameter
```
