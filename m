From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Fri, 24 May 2024 09:15:50 +0000
Message-ID: <313761.rc1613155415@nixpkgs.nixlore.dev>
In-Reply-To: <313761.rc1613093144@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.rc1613093144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1613155415
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    cp -r themes/* $out/share/themes/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Everforest theme for GTK based desktop environments";
> +    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;

Comparing to catppuccin-gtk, https://github.com/NixOS/nixpkgs/blob/980433df445ceadad8c446267dc5a9d029055239/pkgs/data/themes/catppuccin-gtk/default.nix#L89, should this not be `platforms.linux`.
