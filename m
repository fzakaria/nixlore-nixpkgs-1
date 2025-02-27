From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.9.5 -> 1.9.12
Date: Thu, 27 Feb 2025 12:12:38 +0000
Message-ID: <384909.rc1973460276@nixpkgs.nixlore.dev>
In-Reply-To: <384909.patch.176a1ead8e48@nixpkgs.nixlore.dev>
References: <384909@nixpkgs.nixlore.dev> <384909.patch.176a1ead8e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384909#discussion_r1973460276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
> @@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
>    # by default only 70.02% coverage is reached
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace '--cov-fail-under=100' '--cov-fail-under=70'
> +      --replace '--cov-fail-under=100' '--cov-fail-under=68'

```suggestion
      --replace '--cov-fail-under=100' ""
```
this is stupid, we don't care about how much coverage we reach
