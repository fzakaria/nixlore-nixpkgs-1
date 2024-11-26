From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Tue, 26 Nov 2024 17:53:24 +0000
Message-ID: <355122.rc1859006569@nixpkgs.nixlore.dev>
In-Reply-To: <355122.rc1858815596@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.rc1858815596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1859006569
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -1,27 +1,48 @@
> [...]
> +  perl,
> +  substituteAll,
> +  substitute,
> +  cudd,
> +  fetchurl,
> +  nix-update-script,
> +  apple-sdk,
> +  apple-sdk_10_15,

Fixed in #359344
