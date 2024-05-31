From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Fri, 31 May 2024 00:17:09 +0000
Message-ID: <279472.rc1621539359@nixpkgs.nixlore.dev>
In-Reply-To: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.patch.510bff940270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1621539359
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
> @@ -1,26 +1,41 @@
> [...]
>  
> -  meta = with lib; {
> -    homepage = "http://ethanschoonover.com/solarized";
> -    description = "Precision colors for machines and people; Emacs implementation";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ samuelrivas AndersonTorres ];
> +    meta =  {
> +      homepage = "http://ethanschoonover.com/solarized";

This is not the home page for this package.  It's the home page for the Solarized theme.

And please use https.
