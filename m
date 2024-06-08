From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.terminaltexteffects,terminaltexteffects: init at 0.10.1
Date: Sat, 08 Jun 2024 14:40:51 +0000
Message-ID: <318038.rc1632054860@nixpkgs.nixlore.dev>
In-Reply-To: <318038.patch.640f85907011@nixpkgs.nixlore.dev>
References: <318038@nixpkgs.nixlore.dev> <318038.patch.640f85907011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318038#discussion_r1632054860
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltexteffects/default.nix b/pkgs/development/python-modules/terminaltexteffects/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "terminaltexteffects";
> +  version = "0.10.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +

```suggestion

   # no tests on pypi, no tags on github
```
