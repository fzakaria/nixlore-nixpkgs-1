From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neargye-semver: init at 0.3.1
Date: Fri, 25 Apr 2025 10:02:51 +0000
Message-ID: <393018.rc2059946728@nixpkgs.nixlore.dev>
In-Reply-To: <393018.patch.3757e47ad2c4@nixpkgs.nixlore.dev>
References: <393018@nixpkgs.nixlore.dev> <393018.patch.3757e47ad2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393018#discussion_r2059946728
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neargye-semver/package.nix b/pkgs/by-name/ne/neargye-semver/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ ];
> +
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release") ];

This is the default, I thought?
