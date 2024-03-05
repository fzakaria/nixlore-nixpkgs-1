From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 05 Mar 2024 08:54:18 +0000
Message-ID: <292527.rc1512387640@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1511903009@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1511903009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1512387640
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    libglvnd
> +    libxkbcommon
> +    mesa
> +    nspr
> +    nss
> +    pango
> +  ];
> +  buildInputs = xorgLibs ++ libs;

To use the `with` clause (I was importing the whole `xorg` in my derivation), but in the new version I am pulling only the needed libraries directly
