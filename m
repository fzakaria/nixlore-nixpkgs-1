From: "yeoldegrove" <yeoldegrove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Mon, 24 Mar 2025 00:21:04 +0000
Message-ID: <392432.rc2009311839@nixpkgs.nixlore.dev>
In-Reply-To: <392432.rc2009207754@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev> <392432.rc2009207754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432#discussion_r2009311839
X-GitHub-Login: yeoldegrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +          hash = "sha256-PsIN7pg5vCrLlMD7Bm1HTmHK+RGyP10ifx842Kzy4H8=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  meta = with lib; {
> +    homepage = "https://kleiner-brauhelfer.de";
> +    description = "The 'Kleiner-Brauhelfer' is a helper program for homebrewers to create and manage beer batches.";

rechecked this
