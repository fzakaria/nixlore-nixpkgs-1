From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite3-to-mysql: 2.1.6 -> 2.1.7
Date: Mon, 15 Jan 2024 15:24:26 +0000
Message-ID: <280994.rc1452508226@nixpkgs.nixlore.dev>
In-Reply-To: <280994.patch.df47db9a2791@nixpkgs.nixlore.dev>
References: <280994@nixpkgs.nixlore.dev> <280994.patch.df47db9a2791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280994#discussion_r1452508226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sqlite3-to-mysql/default.nix b/pkgs/tools/misc/sqlite3-to-mysql/default.nix
> @@ -18,11 +18,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-RIe4If7R8snbNN2yIPxAh39EQplVyhMF2c0G06Zipds=";
> +    hash = "sha256-TglHny0HgVth3o73GQYddh9sdyQ0L+4J4dJBAeJToiM=";
>    };
>  
>    nativeBuildInputs = with python3Packages; [
>      hatchling
> +    python3Packages.pythonRelaxDepsHook

```suggestion
    pythonRelaxDepsHook
```
