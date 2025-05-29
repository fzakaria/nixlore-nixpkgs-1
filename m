From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-testutils: 1.6.0 -> 1.6.4
Date: Thu, 29 May 2025 17:35:58 +0000
Message-ID: <409941.rc2114440516@nixpkgs.nixlore.dev>
In-Reply-To: <409941.patch.be67d3f77dde@nixpkgs.nixlore.dev>
References: <409941@nixpkgs.nixlore.dev> <409941.patch.be67d3f77dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409941#discussion_r2114440516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-testutils/default.nix b/pkgs/development/python-modules/google-cloud-testutils/default.nix
> @@ -2,42 +2,45 @@
> [...]
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "google-cloud-testutils";
> -  version = "1.6.0";
> +  version = "1.6.4";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
