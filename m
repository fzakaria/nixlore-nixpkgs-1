From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ld-audit-search-mod: init at 0-unstable-2025-06-19
Date: Wed, 30 Jul 2025 20:48:29 +0000
Message-ID: <418244.rc2243827518@nixpkgs.nixlore.dev>
In-Reply-To: <418244.rc2243824178@nixpkgs.nixlore.dev>
References: <418244@nixpkgs.nixlore.dev> <418244.rc2243824178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418244#discussion_r2243827518
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld-audit-search-mod/package.nix b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;
> +    description = "Audit module that modifies ld.so library search behavior";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +  };

@DDoSolitary Do you want be the maintainer or I can take it?
