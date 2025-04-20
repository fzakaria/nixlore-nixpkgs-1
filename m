From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 18:13:10 +0000
Message-ID: <340470.rc2051780477@nixpkgs.nixlore.dev>
In-Reply-To: <340470.patch.a19141a6d034@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev> <340470.patch.a19141a6d034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#discussion_r2051780477
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

Will it try to update to 3.x?
