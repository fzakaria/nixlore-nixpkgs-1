From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Mon, 02 Dec 2024 02:24:12 +0000
Message-ID: <332242.rc1865132424@nixpkgs.nixlore.dev>
In-Reply-To: <332242.patch.b72471ad1126@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev> <332242.patch.b72471ad1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#discussion_r1865132424
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firedragon/default.nix b/pkgs/applications/networking/browsers/firedragon/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    # Upstream already includes some of the bugfix patches that are applied by
> +    # `buildMozillaMach`. Pick out only the relevant ones for Floorp and override
> +    # the list here.
> +    patches = [
> +      ../firefox/env_var_for_system_dir-ff111.patch
> +      ../firefox/no-buildconfig-ffx121.patch
> +    ];

This reference is illegal.

A. Copy them here.
B. Add them to firefox's passthru and reference them here.
