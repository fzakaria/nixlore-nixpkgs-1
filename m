From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Wed, 03 Jul 2024 00:13:53 +0000
Message-ID: <288895.rc1663318235@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1662855265@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1662855265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1663318235
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  unzip,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rainbowcrack";
> +  version = "1.8";
> +
> +  src = fetchurl {

fetchzip still having issue unpacking.
