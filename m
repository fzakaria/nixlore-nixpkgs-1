From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.azure-data-tables: 12.4.4 -> 12.5.0
Date: Mon, 22 Jan 2024 22:53:46 +0000
Message-ID: <280750.rc1462518314@nixpkgs.nixlore.dev>
In-Reply-To: <280750.patch.8337f7b8989c@nixpkgs.nixlore.dev>
References: <280750@nixpkgs.nixlore.dev> <280750.patch.8337f7b8989c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280750#discussion_r1462518314
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-data-tables/default.nix b/pkgs/development/python-modules/azure-data-tables/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-data-tables";
> -  version = "12.4.4";
> +  version = "12.5.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
