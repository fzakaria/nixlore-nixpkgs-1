From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kikit: 1.7.0 -> 1.7.1, use newer `pyproject = true`
Date: Wed, 26 Feb 2025 18:34:30 +0000
Message-ID: <385032.rc1972140624@nixpkgs.nixlore.dev>
In-Reply-To: <385032.patch.f726d3148998@nixpkgs.nixlore.dev>
References: <385032@nixpkgs.nixlore.dev> <385032.patch.f726d3148998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385032#discussion_r1972140624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -19,25 +19,29 @@
> [...]
>    pname = "kikit";
> -  version = "1.7.0";
> -  format = "setuptools";
> +  version = "1.7.1";
> +  pyproject = true;
> +  build-system = [
> +    setuptools
> +  ];

```suggestion
```
