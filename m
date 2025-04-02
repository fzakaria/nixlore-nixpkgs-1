From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.swh-export: init at 1.8.0
Date: Wed, 02 Apr 2025 21:23:10 +0000
Message-ID: <395541.rc2025624920@nixpkgs.nixlore.dev>
In-Reply-To: <395541.rc2025601007@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev> <395541.rc2025601007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541#discussion_r2025624920
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
> +    (lib.cmakeBool "BUILD_JAVA" false)
> +    (lib.cmakeBool "STOP_BUILD_ON_WARNING" true)
> +    (lib.cmakeBool "INSTALL_VENDORED_LIBS" false)
> +  ];
> +
> +  env = {
> +    "LZ4_ROOT" = "${lz4}";

Fixed.
