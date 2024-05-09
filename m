From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Thu, 09 May 2024 08:19:58 +0000
Message-ID: <305316.rc1595129816@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1595129816
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,122 @@
> [...]
> +    };
> +
> +    meta = {
> +      homepage = "https://xon.sh/";
> +      description = "A Python-ish, BASHwards-compatible shell";
> +      changelog = "https://github.com/xonsh/xonsh/raw/${argset.version}/CHANGELOG.rst";
> +      license = with lib.licenses; [ bsd3 ];
> +      maintainers = with lib.maintainers; [ AndersonTorres ];

Probably also want to add `meta.mainProgram`
