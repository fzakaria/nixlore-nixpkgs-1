From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Thu, 25 Jul 2024 04:38:16 +0000
Message-ID: <329794.rc1690789408@nixpkgs.nixlore.dev>
In-Reply-To: <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1690789408
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXxf86vm
> +    xorg.libXtst
> +    fontconfig
> +  ];
> +in
> +  stdenv.mkDerivation rec {

why do we not use `buildMavenPackage` here?
https://nixos.org/manual/nixpkgs/unstable/#maven
