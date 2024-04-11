From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Thu, 11 Apr 2024 15:51:17 +0000
Message-ID: <303276.rc1561257923@nixpkgs.nixlore.dev>
In-Reply-To: <303276.rc1561068935@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.rc1561068935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1561257923
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/libelf.nix b/pkgs/development/embedded/avrdude/libelf.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "0c55bfe1d3020a20bddf6ce57c0d9d98ccb12586";
> +    hash = "sha256-jz7Ef0Eg673IJVZvVNklY40s13LCuMVAc7FGrRI7scQ=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +

Thanks, TIL.
