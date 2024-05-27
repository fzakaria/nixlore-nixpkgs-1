From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Mon, 27 May 2024 17:51:49 +0000
Message-ID: <315143.rc1616297070@nixpkgs.nixlore.dev>
In-Reply-To: <315143.patch.f91c4d43eaad@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev> <315143.patch.f91c4d43eaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#discussion_r1616297070
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-gtk/package.nix b/pkgs/by-name/ca/catppuccin-gtk/package.nix
> @@ -20,73 +19,61 @@ let
> [...]
> -  ];
> -
> -  buildInputs = [
> -    gnome-themes-extra
> +  nativeBuildInputs = [
> +    gtk3
> +    sassc
> +    git

Git? There's no .git in source
