From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Wed, 18 Sep 2024 07:32:42 +0000
Message-ID: <340297.rc1764545976@nixpkgs.nixlore.dev>
In-Reply-To: <340297.rc1759652917@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.rc1759652917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1764545976
X-GitHub-Login: GaetanLepage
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

Done
