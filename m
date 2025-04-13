From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Sun, 13 Apr 2025 19:50:35 +0000
Message-ID: <397794.rc2041196925@nixpkgs.nixlore.dev>
In-Reply-To: <397794.rc2041196528@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.rc2041196528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2041196925
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ruby,
> +  doxygen,
> +  graphviz,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-cmake";
> +  version = "4_4.1.1";

Please have a look at the corresponding repository before you suggest something like that. The answer is: No!
