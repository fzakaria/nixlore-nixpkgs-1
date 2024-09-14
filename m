From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Sat, 14 Sep 2024 03:05:11 +0000
Message-ID: <340297.rc1759652917@nixpkgs.nixlore.dev>
In-Reply-To: <340297.patch.7e8325354ef2@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.patch.7e8325354ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1759652917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    vulkan-loader
> +    wayland
> +  ];
> +
> +  env = {
> +    # COSMIC applications now uses vergen for the About page
> +    # Update the COMMIT_DATE to match when the commit was made
> +    VERGEN_GIT_COMMIT_DATE = commitDate;

1970-01-01 is also a nice date and would made the default update scripts just work with this
