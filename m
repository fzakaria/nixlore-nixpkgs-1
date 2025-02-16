From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sun, 16 Feb 2025 12:02:55 +0000
Message-ID: <382341.rc1957309631@nixpkgs.nixlore.dev>
In-Reply-To: <382341.patch.f2cd48bb9c12@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev> <382341.patch.f2cd48bb9c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#discussion_r1957309631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-standardized-errors/default.nix b/pkgs/development/python-modules/drf-standardized-errors/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    owner = "ghazi-git";
> +    repo = pname;
> +    tag = "v${version}";
> +    hash = "sha256-Gr4nj2dd0kZTc4IbLhb0i3CnY+VZaNnr3YJctyxIgQU=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix test_openapi_utils test
    (fetchpatch {
```
