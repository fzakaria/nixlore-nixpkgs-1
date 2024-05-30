From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Thu, 30 May 2024 15:10:09 +0000
Message-ID: <279472.rc1620918671@nixpkgs.nixlore.dev>
In-Reply-To: <279472.rc1446463843@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.rc1446463843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1620918671
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
> @@ -1,26 +1,43 @@
> [...]
> -  meta = with lib; {
> +  meta =  {
>      homepage = "http://ethanschoonover.com/solarized";
>      description = "Precision colors for machines and people; Emacs implementation";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ samuelrivas AndersonTorres ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

Theey agreed. Let's move on this.
