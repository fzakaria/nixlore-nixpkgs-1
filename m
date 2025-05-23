From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rm empty inherit
Date: Fri, 23 May 2025 03:59:35 +0000
Message-ID: <408584.rc2103747231@nixpkgs.nixlore.dev>
In-Reply-To: <408584.rc2103725065@nixpkgs.nixlore.dev>
References: <408584@nixpkgs.nixlore.dev> <408584.rc2103725065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408584#discussion_r2103747231
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
> @@ -24,5 +24,15 @@ symlinkJoin {
> [...]
> +      longDescription
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      mainProgram
> +      ;
> +  };

Thanks for the explanation.  A note would be good, but I do not have a strong opinion on this.
