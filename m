From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l8w8jwt: init at 2.5.0
Date: Wed, 17 Sep 2025 12:22:33 +0000
Message-ID: <419637.rc2355335832@nixpkgs.nixlore.dev>
In-Reply-To: <419637.patch.05810d4eb44f@nixpkgs.nixlore.dev>
References: <419637@nixpkgs.nixlore.dev> <419637.patch.05810d4eb44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419637#discussion_r2355335832
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "l8w8jwt";
> +  version = "2.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GlitchedPolygons";
> +    repo = "l8w8jwt";

Looks like this upstream was migrated to codeberg recently:

https://github.com/GlitchedPolygons/l8w8jwt?tab=readme-ov-file

> Development of this project has been migrated to: https://codeberg.org/GlitchedPolygons/l8w8jwt
