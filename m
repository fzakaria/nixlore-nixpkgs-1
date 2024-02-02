From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] autobrr: add package/module/test for autobrr
Date: Fri, 02 Feb 2024 16:11:52 +0000
Message-ID: <283389.rc1476258025@nixpkgs.nixlore.dev>
In-Reply-To: <283389.r1859601841@nixpkgs.nixlore.dev>
References: <283389@nixpkgs.nixlore.dev> <283389.r1859601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283389#discussion_r1476258025
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    owner = "autobrr";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-pjr/Sb2rNZQfeATb58oTxj9l1SF8+VOZBMGUh1cBW+o=";
> +  };
> +
> +  pnpm-deps = stdenvNoCC.mkDerivation {
> +

```suggestion
```
