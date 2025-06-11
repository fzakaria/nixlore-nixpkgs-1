From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Wed, 11 Jun 2025 12:14:26 +0000
Message-ID: <413330.rc2139978777@nixpkgs.nixlore.dev>
In-Reply-To: <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2139978777
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +        "NIX_FMOD_PASSWORD"
> +      ];
> +
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = hash;
> +
> +      builder = builtins.toFile "builder.sh" ''

Is there a reason this can't just be directly put into buildPhase?
