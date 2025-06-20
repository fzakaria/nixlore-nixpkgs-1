From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 20 Jun 2025 11:54:17 +0000
Message-ID: <374302.rc2158785338@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2091894200@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2091894200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2158785338
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  meta = {
> +    description = "Global Menu for Vala Panel/XFCE/Budgie/Mate";
> +    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ perchun ];
> +    platforms = lib.platforms.linux;
> +    # needs https://github.com/rilian-la-te/vala-panel
> +    broken = enableValapanel;

This was already discussed
https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070263204
