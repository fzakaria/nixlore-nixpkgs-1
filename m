From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Sun, 16 Mar 2025 21:46:08 +0000
Message-ID: <377524.rc1997731754@nixpkgs.nixlore.dev>
In-Reply-To: <377524.patch.a2b1a0c8fcbd@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.patch.a2b1a0c8fcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r1997731754
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cppyy-backend
> +  ];
> +
> +  patches = [
> +    ./cpycppy-setup.patch
> +  ];
> +
> +  dontUseCmakeConfigure = true;

probably not necessary?
