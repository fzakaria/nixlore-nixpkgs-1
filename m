From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sat, 29 Jun 2024 04:28:56 +0000
Message-ID: <320146.rc1659529340@nixpkgs.nixlore.dev>
In-Reply-To: <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.patch.6ef5c4af0d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1659529340
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libxkbcommon.dev
> +    wayland
> +    xorg.libxcb
> +    xorg.libX11
> +  ];
> +
> +  runtimeDependencies = [
> +    noto-fonts-color-emoji

We are `patchelf` it into the package?? If you need it, you probably want to put it somewhere in the package, or offer it by environment variables set in a wrapper.
