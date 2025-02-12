From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Wed, 12 Feb 2025 06:37:30 +0000
Message-ID: <317162.rc1952062694@nixpkgs.nixlore.dev>
In-Reply-To: <317162.rc1916924566@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.rc1916924566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1952062694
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

The new [`2025.1.1`](https://github.com/hoppscotch/hoppscotch/releases/tag/2025.1.1) release uses pnpm v10.2.1, so I'll resolve this review.
