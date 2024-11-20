From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Wed, 20 Nov 2024 18:11:31 +0000
Message-ID: <357156.rc1850777930@nixpkgs.nixlore.dev>
In-Reply-To: <357156.rc1850119113@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev> <357156.rc1850119113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#discussion_r1850777930
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-BWI9KkHELgJmWcdSaS51yj+W+11PdBpncwyf9SwYhHw=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-6CTbJ0o9/HzCp9DK1YnPO3mZ1CINgja/plwDRShn+Ls=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

This basically the default regex for `nix-update`. It should be able to figure out new versions without this
