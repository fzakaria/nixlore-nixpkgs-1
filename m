From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 18:34:00 +0000
Message-ID: <340470.rc2051783880@nixpkgs.nixlore.dev>
In-Reply-To: <340470.rc2051780477@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev> <340470.rc2051780477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#discussion_r2051783880
X-GitHub-Login: GaetanLepage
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

Oh wait, your comment is on `box2d_2`. You are right, I should remove the updater!
