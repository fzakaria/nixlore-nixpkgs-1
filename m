From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite3-to-mysql: 2.3.2 -> 2.4.0
Date: Wed, 30 Apr 2025 23:33:18 +0000
Message-ID: <393678.rc2069663833@nixpkgs.nixlore.dev>
In-Reply-To: <393678.patch.7c4ffbd2f57a@nixpkgs.nixlore.dev>
References: <393678@nixpkgs.nixlore.dev> <393678.patch.7c4ffbd2f57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393678#discussion_r2069663833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
> @@ -10,16 +10,16 @@
> [...]
>  python3Packages.buildPythonApplication rec {
>    pname = "sqlite3-to-mysql";
> -  version = "2.3.2";
> +  version = "2.4.0";
>    format = "pyproject";
>  
> -  disabled = python3Packages.pythonOlder "3.8";
> +  disabled = python3Packages.pythonOlder "3.9";

```suggestion
```
that will never trip, so we can also remove it completely
