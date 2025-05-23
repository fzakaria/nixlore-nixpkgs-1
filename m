From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 17:30:07 +0000
Message-ID: <408513.rc2105110689@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105101795@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105101795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105110689
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/quick-webapps"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Web applications at your fingertips";

I generally try to follow whichever tagline upstream provides but I guess this works too
