From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 17 Jan 2025 05:05:11 +0000
Message-ID: <350065.rc1919559474@nixpkgs.nixlore.dev>
In-Reply-To: <350065.rc1916931716@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.rc1916931716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r1919559474
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  nodejs,
> +  pnpm,

Seems to work with 10 after a rebase
