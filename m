From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fumosay: init at 1.2.2
Date: Fri, 07 Mar 2025 23:30:01 +0000
Message-ID: <388027.rc1985840793@nixpkgs.nixlore.dev>
In-Reply-To: <388027.patch.c927a5be2b17@nixpkgs.nixlore.dev>
References: <388027@nixpkgs.nixlore.dev> <388027.patch.c927a5be2b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388027#discussion_r1985840793
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fumosay/package.nix b/pkgs/by-name/fu/fumosay/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "fumosay";
> +  version = "1.2.2";
> +
> +  buildInputs = [
> +    libunistring
> +  ];

move below src
