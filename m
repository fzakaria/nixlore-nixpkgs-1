From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: migrate to by-name
Date: Tue, 15 Jul 2025 14:06:52 +0000
Message-ID: <425127.rc2207604231@nixpkgs.nixlore.dev>
In-Reply-To: <425127.patch.31c1369438d1@nixpkgs.nixlore.dev>
References: <425127@nixpkgs.nixlore.dev> <425127.patch.31c1369438d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425127#discussion_r2207604231
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instaloader/package.nix b/pkgs/by-name/in/instaloader/package.nix
> @@ -1,43 +1,39 @@
> [...]
> -buildPythonPackage rec {
> +python3Packages.buildPythonPackage rec {
>    pname = "instaloader";
>    version = "4.14.1";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = python3Packages.pythonOlder "3.6";

```suggestion
```
