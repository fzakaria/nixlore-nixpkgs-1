From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:21:28 +0000
Message-ID: <262427.rc2041102707@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041102707
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  # Deps src and hash for ui subdirectory
> +  npmDeps_ui = fetchNpmDeps {
> +    name = "npm-deps-ui";
> +    src = "${src}/ui";
> +    hash = "sha256-28jw+w/WLd7lR9ewmvA033D4Fj22qIWe8aUu23oLjLs=";
> +  };
> +in
> +buildNpmPackage rec {

Unless I'm mistaken, you don't need `rec`
