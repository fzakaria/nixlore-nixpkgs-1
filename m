From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme-transparent: init at 0-unstable-2024-03-22
Date: Sun, 03 Nov 2024 22:42:23 +0000
Message-ID: <343373.rc1827083213@nixpkgs.nixlore.dev>
In-Reply-To: <343373.rc1826861850@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev> <343373.rc1826861850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373#discussion_r1827083213
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Materia Transparent is a Material Design theme for GNOME/GTK based desktop environments.";
> +    homepage = "https://github.com/ckissane/materia-theme-transparent";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.corbinwunderlich ];

Done. Thanks :)
