From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neargye-semver: init at 0.3.1
Date: Sat, 26 Apr 2025 11:24:56 +0000
Message-ID: <393018.rc2061264871@nixpkgs.nixlore.dev>
In-Reply-To: <393018.rc2059947055@nixpkgs.nixlore.dev>
References: <393018@nixpkgs.nixlore.dev> <393018.rc2059947055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393018#discussion_r2061264871
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neargye-semver/package.nix b/pkgs/by-name/ne/neargye-semver/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ ];
> +
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release") ];
> +

Enabled!
