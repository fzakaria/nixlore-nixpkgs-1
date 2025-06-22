From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 18:04:09 +0000
Message-ID: <418925.rc2160419776@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160419776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.16.3";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "gesellkammer";
> +    repo = "pyliblo3";
> +    tag = "v${version}";
> +    sha256 = "sha256-QfwZXkUT4U2Gfbv3rk0F/bze9hwJGn7H8t0X1SWqIuc=";

```suggestion
    hash = "sha256-QfwZXkUT4U2Gfbv3rk0F/bze9hwJGn7H8t0X1SWqIuc=";
```
