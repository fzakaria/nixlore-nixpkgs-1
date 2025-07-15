From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.12.4 -> 1.12.6
Date: Tue, 15 Jul 2025 20:50:34 +0000
Message-ID: <422168.rc2208645625@nixpkgs.nixlore.dev>
In-Reply-To: <422168.rc2208242859@nixpkgs.nixlore.dev>
References: <422168@nixpkgs.nixlore.dev> <422168.rc2208242859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422168#discussion_r2208645625
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -14,19 +14,23 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-x5tbLoNGBT3tS+QXn0piFMM8+uqoQt8gfQJap1TyLmQ=";
> +    hash = "sha256-7JT8BMKUhIwYMkIwr2mD8IQLDpldcDtAKh6R1tbAKMw=";
>    };
>  
>    pnpmDeps = pnpm_10.fetchDeps {
>      inherit (finalAttrs) pname src;
>      fetcherVersion = 1;

Looks like the hashes are identical again with version 2. Thanks for suggesting that!
