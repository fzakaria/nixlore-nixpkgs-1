From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:11:48 +0000
Message-ID: <305132.rc1573918964@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.5b4649b2c6a5@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.5b4649b2c6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573918964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplesamlphp/package.nix b/pkgs/by-name/si/simplesamlphp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-Qmy9fuZq8MBqvYV6/u3Dg92pHHicuUhdNeB22u4hwwA=";
> +  };
> +
> +  php = php.buildEnv {
> +    extensions =
> +      { enabled
> +      , all
> +      ,

```suggestion
```
