From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Thu, 11 Apr 2024 13:57:41 +0000
Message-ID: <303276.rc1561068935@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.55ddcaf70d70@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.55ddcaf70d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1561068935
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
that's done in the cmake setup hook. https://github.com/NixOS/nixpkgs/blob/f59f29659e1db1130f87936ef9f2a11a71b3a99c/pkgs/by-name/cm/cmake/setup-hook.sh#L111
