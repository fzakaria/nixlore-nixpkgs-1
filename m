From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.unearth: 0.12.1 -> 0.14.0
Date: Tue, 16 Jan 2024 08:07:43 +0000
Message-ID: <281206.rc1453055345@nixpkgs.nixlore.dev>
In-Reply-To: <281206.patch.eb557de5dd10@nixpkgs.nixlore.dev>
References: <281206@nixpkgs.nixlore.dev> <281206.patch.eb557de5dd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281206#discussion_r1453055345
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -15,14 +15,14 @@
>  
>  buildPythonPackage rec {
>    pname = "unearth";
> -  version = "0.12.1";
> +  version = "0.14.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
