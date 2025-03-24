From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] sfml: 2.5.1 -> 3.0.0
Date: Mon, 24 Mar 2025 01:37:50 +0000
Message-ID: <387764.rc2009343754@nixpkgs.nixlore.dev>
In-Reply-To: <387764.patch.2fe0f0563b1e@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev> <387764.patch.2fe0f0563b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764#discussion_r2009343754
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenes/package.nix b/pkgs/by-name/si/simplenes/package.nix
> @@ -13,24 +13,28 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "amhndu";
>      repo = "SimpleNES";
> -    rev = "4edb7117970c21a33b3bfe11a6606764fffc5173";
> -    sha256 = "1nmwj431iwqzzcykxd4xinqmg0rm14mx7zsjyhcc5skz7pihz86g";
> +    rev = "154a2fd4f2f2611a27197aa8d802bbcdfd1a0ea3";

Whats up with this rev change? This is not reflected in commit title nor `version`
