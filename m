From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 02:00:46 +0000
Message-ID: <389092.rc1990415456@nixpkgs.nixlore.dev>
In-Reply-To: <389092.patch.db302ff3cfc7@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev> <389092.patch.db302ff3cfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#discussion_r1990415456
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -6,11 +6,14 @@
>  }:
>  python3.pkgs.buildPythonApplication rec {
>    pname = "exegol";
> -  version = "4.3.9";
> -  format = "setuptools";
> +  version = "4.3.10";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
