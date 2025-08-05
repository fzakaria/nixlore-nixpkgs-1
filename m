From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bracex: 2.5.post1 -> 2.6
Date: Tue, 05 Aug 2025 08:42:43 +0000
Message-ID: <420131.rc2253581532@nixpkgs.nixlore.dev>
In-Reply-To: <420131.patch.0b960f70b8d3@nixpkgs.nixlore.dev>
References: <420131@nixpkgs.nixlore.dev> <420131.patch.0b960f70b8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420131#discussion_r2253581532
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
> @@ -9,13 +9,13 @@
>  
>  buildPythonPackage rec {
>    pname = "bracex";
> -  version = "2.5.post1";
> +  version = "2.6";
>    format = "pyproject";
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
