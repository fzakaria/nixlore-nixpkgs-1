From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Sat, 18 Jan 2025 07:47:40 +0000
Message-ID: <317162.rc1921002500@nixpkgs.nixlore.dev>
In-Reply-To: <317162.rc1916924566@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.rc1916924566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1921002500
X-GitHub-Login: GetPsyched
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

They seem to support pnpm v6+, so this _should_ be fine? [tm]
https://docs.hoppscotch.io/documentation/self-host/community-edition/prerequisites#pnpm

I've asked the upstream devs just to make sure anyway.
