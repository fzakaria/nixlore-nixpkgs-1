From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rm empty inherit
Date: Fri, 23 May 2025 03:49:38 +0000
Message-ID: <408584.rc2103736379@nixpkgs.nixlore.dev>
In-Reply-To: <408584.rc2103725065@nixpkgs.nixlore.dev>
References: <408584@nixpkgs.nixlore.dev> <408584.rc2103725065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408584#discussion_r2103736379
X-GitHub-Login: Prince213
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

It's also need here:
https://github.com/NixOS/nixpkgs/blob/5fd725ebdf5398e62ec4b574fe614a6f68d6b037/pkgs/by-name/ge/gepetto-viewer/package.nix#L98-L109
