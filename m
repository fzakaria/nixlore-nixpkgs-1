From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chalk: init at 1.29.4
Date: Wed, 26 Mar 2025 18:35:27 +0000
Message-ID: <393146.rc2014797012@nixpkgs.nixlore.dev>
In-Reply-To: <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
References: <393146@nixpkgs.nixlore.dev> <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393146#discussion_r2014797012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chalk/package.nix b/pkgs/by-name/ch/chalk/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "x86_64-linux" = "sha256-hlNljLJm+m7l+Djni+ATKyWKSGKSDP0YN3CuJ4fXmWg=";
> +  };
> +  chalkHash = chalkHashByNixSystem."${stdenv.system}";
> +  chalkPathPieces = chalkPathPiecesByNixSystem."${stdenv.system}";
> +  chalkUrl = "https://api.chalk.ai/v1/install/${chalkPathPieces}/v${chalkVersion}";
> +in
> +stdenv.mkDerivation {
> +  name = "chalk";

```suggestion
  pname = "chalk";
```
