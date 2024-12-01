From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Sun, 01 Dec 2024 20:58:59 +0000
Message-ID: <324581.rc1865013587@nixpkgs.nixlore.dev>
In-Reply-To: <324581.patch.8f4db000fcfa@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev> <324581.patch.8f4db000fcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581#discussion_r1865013587
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  prePatch = ''
> +    # Relax install dependency requirements
> +    substituteInPlace setup.py \
> +      --replace "pyQt6>=6.5.0,<=6.6.1" "pyQt6" \
> +      --replace "pyQt6-Qt6>=6.5.0,<=6.6.1" ""
> +  '';
> +
> +  nativeBuildInputs = [ setuptools ];

need to check if this is needed again
