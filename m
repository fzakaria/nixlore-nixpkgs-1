From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scram_2, scram_3: init
Date: Thu, 18 Jul 2024 20:58:06 +0000
Message-ID: <267306.rc1683496241@nixpkgs.nixlore.dev>
In-Reply-To: <267306.patch.5ce3308e6c25@nixpkgs.nixlore.dev>
References: <267306@nixpkgs.nixlore.dev> <267306.patch.5ce3308e6c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267306#discussion_r1683496241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scram_2/package.nix b/pkgs/by-name/sc/scram_2/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +        "-"
> +      ]
> +      [
> +        "_"
> +        "_"
> +      ]
> +      finalAttrs.version
> +  }";

```suggestion
  SCRAM_VERSION = "V${lib.replaceStrings [ "." "-" ] [ "_" "_" ] finalAttrs.version}";
```
