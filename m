From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Sun, 31 Mar 2024 20:29:06 +0000
Message-ID: <279472.rc1545797573@nixpkgs.nixlore.dev>
In-Reply-To: <279472.rc1446463843@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.rc1446463843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1545797573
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

As I have said, they's a very sporadic contributor.
They don't even add themself as maintainer of copilot...
