From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:42:45 +0000
Message-ID: <364975.rc1885068454@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885068454
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "NewDawn0";
> +    repo = "ansi";
> +    rev = "6b6d3b991706247af90f3f72c67238144f77a928";
> +    hash = "sha256-/JRG5qZlEOUJ/R37bl8x8okwlVLjlXUcSg7VMkulY0M=";
> +  };
> +  buildInputs = [ zig ];
> +  buildPhase = ''
> +    export LIBRARY_PATH=/usr/lib

? /usr/lib does not exist in Nix(OS)
