From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Tue, 16 Apr 2024 15:42:42 +0000
Message-ID: <303912.rc1567587726@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1567587726
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/package.nix b/pkgs/by-name/li/littlenavmap/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-u3H2U+8HZD18Yt6UB7QTTQOrrzN03PGolbFYddG8AIc=";
> +  };
> +
> +  ATOOLS_LIB_PATH = atools;
> +  ATOOLS_INC_PATH = "${atools}/include/src";
> +  MARBLE_LIB_PATH = "${customMarble}/lib";
> +  MARBLE_INC_PATH = "${customMarble}/include";

is this required for the compiler finding the libraries, etc.? i mean, you've already got these packages in buildInputs.
