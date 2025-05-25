From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Sun, 25 May 2025 23:08:10 +0000
Message-ID: <410675.rc2106331322@nixpkgs.nixlore.dev>
In-Reply-To: <410675.rc2106273238@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.rc2106273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106331322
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

I'm searched for desktop items and nix, where I ultimately  found https://www.reddit.com/r/NixOS/s/RhoTaDMC6r and then I tried to figure out how to make a desktop item only for nixos and not Darwin. It did work successfully though I guess incorrectly?  Please let me know how this should be done properly. Thanks.
