From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Mon, 26 May 2025 02:45:55 +0000
Message-ID: <410675.rc2106425870@nixpkgs.nixlore.dev>
In-Reply-To: <410675.rc2106273238@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.rc2106273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106425870
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -100,6 +68,18 @@ buildGoModule rec {
> [...]
> +      makeDesktopItem \
> +        --name "GURPS Character Sheet" \
> +        --exec "gcs" \
> +        --comment "${meta.description}" \
> +        --desktop-file $out/share/applications/gcs.desktop \
> +        --categories "Game;Roleplaying;"
> +    ''}
> +

I believe I reverted the changes you didn't like. Let me know if I missed anything.
