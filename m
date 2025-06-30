From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bink-player: init at 2025.05
Date: Mon, 30 Jun 2025 17:53:13 +0000
Message-ID: <417387.rc2175605922@nixpkgs.nixlore.dev>
In-Reply-To: <417387.rc2165084812@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev> <417387.rc2165084812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387#discussion_r2175605922
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bink-player";
> +  version = "2025.05";
> +
> +  src = fetchurl {
> +    url = "https://www.radgametools.com/down/Bink/BinkLinuxPlayer.7z";

Thank you! I switched the PR over to a web archive URL.
