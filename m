From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: update to git HEAD and fix build
Date: Sat, 07 Jun 2025 12:25:15 +0000
Message-ID: <414270.rc2133794095@nixpkgs.nixlore.dev>
In-Reply-To: <414270.rc2133434584@nixpkgs.nixlore.dev>
References: <414270@nixpkgs.nixlore.dev> <414270.rc2133434584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414270#discussion_r2133794095
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -72,7 +79,18 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DBUILD_WITH_FENNEL=On"
> +    "-DBUILD_WITH_JANET=On"
> +    "-DBUILD_WITH_JS=On"
> +    "-DBUILD_WITH_LUA=On"
> +    "-DBUILD_WITH_RUBY=On"
> +    "-DBUILD_WITH_SCHEME=On"
> +    "-DBUILD_WITH_SQUIRREL=On"
> +  ];

I updated em all to use `cmakeBool`, thanks!
