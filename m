From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-look: 0.2.6 -> 0.2.7
Date: Wed, 29 May 2024 17:55:09 +0000
Message-ID: <315610.rc1619276009@nixpkgs.nixlore.dev>
In-Reply-To: <315610.patch.d15ad40a2252@nixpkgs.nixlore.dev>
References: <315610@nixpkgs.nixlore.dev> <315610.patch.d15ad40a2252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315610#discussion_r1619276009
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -55,15 +49,25 @@ buildGoModule rec {
> [...]
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +    )
> +  '';
> +
>    meta = with lib; {
>      homepage = "https://github.com/nwg-piotr/nwg-look";
> -    description = "Nwg-look is a GTK3 settings editor, designed to work properly in wlroots-based Wayland environment.";
> +    description =

Please undo this change.
