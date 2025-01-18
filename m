From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Sat, 18 Jan 2025 13:52:19 +0000
Message-ID: <317162.rc1921068419@nixpkgs.nixlore.dev>
In-Reply-To: <317162.rc1916924566@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.rc1916924566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1921068419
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

Got a reply back from upstream. They use whatever is the latest on the `npm` registry; and as of writing, `pnpm` is still 9.15.4. So, thanks for the review! Though it'll be a while until I revisit packaging this, when I do so I'll address this.
