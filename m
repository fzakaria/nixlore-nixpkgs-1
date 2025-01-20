From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Mon, 20 Jan 2025 08:42:14 +0000
Message-ID: <374879.rc1921997629@nixpkgs.nixlore.dev>
In-Reply-To: <374879.rc1921619253@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev> <374879.rc1921619253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#discussion_r1921997629
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +    libgcc
> +    libxkbcommon
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +  ];

I've made it so xorg libs only get included if the system is *not* darwin. I assume that's what you wanted.
