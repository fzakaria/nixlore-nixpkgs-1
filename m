From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-playground: init at 1.0.1
Date: Tue, 25 Feb 2025 14:57:37 +0000
Message-ID: <384171.rc1969955703@nixpkgs.nixlore.dev>
In-Reply-To: <384171.patch.493c8654e56a@nixpkgs.nixlore.dev>
References: <384171@nixpkgs.nixlore.dev> <384171.patch.493c8654e56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384171#discussion_r1969955703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-playground/package.nix b/pkgs/by-name/ni/nix-playground/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "nix-playground";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  disabled = python3.pkgs.pythonOlder "3.11";
> +

```suggestion
```
This is will never be true at this point
