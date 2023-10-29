From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-update: init
Date: Sun, 29 Oct 2023 20:00:35 +0000
Message-ID: <262156.rc1375503408@nixpkgs.nixlore.dev>
In-Reply-To: <262156.rc1375490929@nixpkgs.nixlore.dev>
References: <262156@nixpkgs.nixlore.dev> <262156.rc1375490929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262156#discussion_r1375503408
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -160,6 +160,10 @@
>  
>  - `getent` has been moved from `glibc`'s `bin` output to its own dedicated output, reducing closure size for many dependents. Dependents using the `getent` alias should not be affected; others should move from using `glibc.bin` or `getBin glibc` to `getent` (which also improves compatibility with non-glibc platforms).
>  
> +- `maintainers/scripts/update-luarocks-packages` is now a proper package
> +  `luarocks-packages-updater` that can be run to maintain out-of-tree luarocks
> +  packages
> +

it might be the wrong section but I think it's worth reporting, like when the vim plugins updater got changed, you got surprised, you got surprised it disappeared (I think even fewer people use the luarocks updater but I am often surprised by people using code I didnt think anyone would use).
