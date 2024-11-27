From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Wed, 27 Nov 2024 16:17:23 +0000
Message-ID: <359145.c2504281280@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2504281280
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idk why the hash on my machine is different from Ofborg's. Maybe related to `useFetchCargoVendor`?

```
...
Fetching https://crates.io/api/v1/crates/zerocopy-derive/0.7.35/download -> tarballs/zerocopy-derive-0.7.35.tar.gz
buildPhase completed in 50 seconds
error: hash mismatch in fixed-output derivation '/nix/store/ys95sazfz0f9l938xdp6n8cv3xd5aanc-topiary-0.5.1-vendor-staging.drv':
         specified: sha256-o3Y37W6d2kVI6zsyrOZ8UJXehhDVeFYE+BZPiMq3ArY=
            got:    sha256-bk5993v0wn/emzJKvxaPBYjqCmP0BpOuFMga7ZOyqXg=
error: 1 dependencies of derivation '/nix/store/gg0484pq66kx8lxrh8gn36wwl621n3h1-topiary-0.5.1-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xiw5ib3sz4jryz4pkprlkv0g69jpwgv-topiary-0.5.1.drv' failed to build
```

Upd: `cargoHash` (using  `useFetchCargoVendor`) on linux and darwin is different...
