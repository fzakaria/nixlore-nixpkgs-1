From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sat, 27 Jan 2024 22:50:56 +0000
Message-ID: <283860.rc1468674492@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468591623@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468591623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468674492
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "2023.3_5064";
> +
> +  src = fetchurl {
> +    url = "https://infinitekind.com/stabledl/${finalAttrs.version}/moneydance-linux.tar.gz";
> +    hash = "sha256-liU47bTKGBhDCnEQaKA0rUNPmBYH/zMJ7FOhmt5hQ14=";
> +  };
> +
> +  jdk = openjdk21.override { enableJavaFX = true; };

Ah yes, that's good; I'm learning things about derivations today (I'm quite new to this). And that's not a totally theoretical benefit, since Moneydance supports plugins written in Java.
