From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 22:18:56 +0000
Message-ID: <384740.rc1972501506@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1972263942@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1972263942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972501506
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    qt6.qt3d
> +    qt6.qtbase
> +    qt6.qtwayland
> +    xorg.libX11
> +    xorg.libxcb
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil

initially i tried to build this package outside of the nixpkgs repository, and i ran into many errors due to missing libraries. i've been really struggling with this whole qt setup. i'll check these libs again.
