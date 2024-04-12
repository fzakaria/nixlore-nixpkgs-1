From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: 2.6-1 -> 2.7-1
Date: Fri, 12 Apr 2024 13:46:54 +0000
Message-ID: <303608.c2051796654@nixpkgs.nixlore.dev>
In-Reply-To: <303608@nixpkgs.nixlore.dev>
References: <303608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303608#issuecomment-2051796654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hash error makes absolutely no sense to me.
- Builds fine for all architectures on my machine.
- Builds fine on ofborg for `aarch64-linux` but not for `x86_64-linux`
- Doesn't build on another `x86_64-linux` system of mine

```
[gaetan@server:~]$ nix build github:GaetanLepage/nixpkgs/dkjson#luaPackages.dkjson --refresh
error: hash mismatch in fixed-output derivation '/nix/store/lgi0k122aimjw3x0jlb4v7kkkb5az5bd-dkjson-2.7.tar.gz.drv':
         specified: sha256-n3jS4mD1k5lFYB/R9SeaIEvWccfjFoOQSbNvqCCsiMk=
            got:    sha256-TFGmIQLy9r23Z3fx23NgUJtKARaANYi06CVfQ1ryOVw=
error: 1 dependencies of derivation '/nix/store/sbywjyqy6x5hs1gh6pgap7rpqaf8mqpb-lua5.2-dkjson-2.7-1.drv' failed to build
```
