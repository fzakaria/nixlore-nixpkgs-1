From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Sat, 15 Mar 2025 01:30:04 +0000
Message-ID: <389933.rc1996488542@nixpkgs.nixlore.dev>
In-Reply-To: <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r1996488542
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "xdg-desktop-portal backend for wlroots based compositors, providing screenshot and screencast";
> +    homepage = "https://github.com/waycrate/xdg-desktop-portal-luminous";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ ];
> +  };

Since you are adding a new package, please add yourself as a maintainer for the package
