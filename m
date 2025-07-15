From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.12.4 -> 1.12.6
Date: Tue, 15 Jul 2025 18:00:26 +0000
Message-ID: <422168.rc2208242859@nixpkgs.nixlore.dev>
In-Reply-To: <422168.patch.9ac1f1812b52@nixpkgs.nixlore.dev>
References: <422168@nixpkgs.nixlore.dev> <422168.patch.9ac1f1812b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422168#discussion_r2208242859
X-GitHub-Login: Scrumplex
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

Could you set this to 2 and see if the hashes are identical again?
