From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Tue, 09 Jan 2024 18:36:09 +0000
Message-ID: <279472.rc1446463843@nixpkgs.nixlore.dev>
In-Reply-To: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.patch.510bff940270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1446463843
X-GitHub-Login: jian-lin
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

Not sure about this removal too.

This person has not touched this package since [2019](https://github.com/NixOS/nixpkgs/commit/0b504bc6ff5bbb076094ee39b4656dfe058eeabd).
