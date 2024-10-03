From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:55:25 +0000
Message-ID: <345940.rc1786475642@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.ca15b5599245@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.ca15b5599245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786475642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cte/default.nix b/pkgs/development/python-modules/django-cte/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-cte";
> +  version = "1.3.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "dimagi";
> +    repo = pname;

```suggestion
    repo = "django-cte";
```
