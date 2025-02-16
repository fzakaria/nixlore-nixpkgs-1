From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sun, 16 Feb 2025 12:02:27 +0000
Message-ID: <382341.rc1957309537@nixpkgs.nixlore.dev>
In-Reply-To: <382341.patch.f2cd48bb9c12@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev> <382341.patch.f2cd48bb9c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#discussion_r1957309537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-standardized-errors/default.nix b/pkgs/development/python-modules/drf-standardized-errors/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "drf-standardized-errors";
> +  version = "0.14.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ghazi-git";
> +    repo = pname;

```suggestion
    repo = "drf-standardized-errors";
```
we don't want to do that pattern anymore
