From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Wed, 15 Jan 2025 16:01:07 +0000
Message-ID: <317162.rc1916924566@nixpkgs.nixlore.dev>
In-Reply-To: <317162.patch.804e513a5567@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.patch.804e513a5567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1916924566
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch-community-edition/package.nix b/pkgs/by-name/ho/hoppscotch-community-edition/package.nix
> @@ -0,0 +1,122 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  makeBinaryWrapper,
> +  nodejs,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
