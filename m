From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] homepage-dashboard: 0.10.9 -> 1.0.4
Date: Thu, 20 Mar 2025 05:59:24 +0000
Message-ID: <391235.rc2004871386@nixpkgs.nixlore.dev>
In-Reply-To: <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev> <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235#discussion_r2004871386
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
> @@ -1,15 +1,16 @@
>  {
> -  buildNpmPackage,
>    fetchFromGitHub,
>    nodePackages,
> +  makeWrapper,

makeBinaryWrapper?
