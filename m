From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.1-unstable-2024-04-01 -> 1.6.0
Date: Sun, 15 Sep 2024 21:53:06 +0000
Message-ID: <342144.rc1760351253@nixpkgs.nixlore.dev>
In-Reply-To: <342144.r2305621050@nixpkgs.nixlore.dev>
References: <342144@nixpkgs.nixlore.dev> <342144.r2305621050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342144#discussion_r1760351253
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    rev = "659422ecb2810f91446a71e52b82524d4f1755d8";
> -    sha256 = "sha256-CH8gcfkjSAknG6kKHp0aODcrjEJjzHbgeVaE/PK1zRA=";
> +    rev = "5adf1176e8c12c073ad244cac7773a7808ed2021";
> +    sha256 = "sha256-oY4oeSttM8LLXLirYq/B7Nzajkg4Pw26uig5gZxqU3s=";
>    };
>  
> -  cargoHash = "sha256-GtGWuvYdxP3dgGekoXYaM+lnZJBgJX1UIWe0EH+/52M=";
> +  cargoHash = "sha256-1QLVtNGaxdLfnazUeAFUSqadQT+J3NY40zUDa6LCtiY=";

```
error: hash mismatch in fixed-output derivation '/nix/store/626kmq2h62g5pz1g1jn4a6hf9zg1qm19-tere-1.6.0-vendor.tar.gz.drv':
         specified: sha256-1QLVtNGaxdLfnazUeAFUSqadQT+J3NY40zUDa6LCtiY=
            got:    sha256-UWZWm6wDiQqUNcWV1nDUWXVhWgqoVUCDWz09cRkiPKg=
error: 1 dependencies of derivation '/nix/store/a2wyrrbxm3sp1mhhm2vs7kjl2y0z38bz-tere-1.6.0.drv' failed to build
```
