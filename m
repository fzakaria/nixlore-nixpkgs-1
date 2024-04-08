From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2world: init at unstable-2024-02-25
Date: Mon, 08 Apr 2024 16:54:32 +0000
Message-ID: <302303.rc1556149106@nixpkgs.nixlore.dev>
In-Reply-To: <302303.rc1555011195@nixpkgs.nixlore.dev>
References: <302303@nixpkgs.nixlore.dev> <302303.rc1555011195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302303#discussion_r1556149106
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm2world/package.nix b/pkgs/by-name/os/osm2world/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    owner = "tordanik";
> +    repo = "OSM2World";
> +    rev = "dda165854fb0b5b8c1116afed12703c4ee7f3fdb";
> +    hash = "sha256-4mwoM3jCwkzlTkvAVJuIAsWgPGBWH25jmFz27oFl/E4=";
> +  };
> +
> +  mvnHash = "sha256-Wcq3NOCschbv7e+1i4HyCn0BnRTbwF0V8yurME0QRXs=";
> +  mvnParameters = "-Dmaven.test.skip"; # A single test requires internet connection.

@SuperSandro2000 , finally found a way. Please re-review. :)
