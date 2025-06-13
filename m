From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prov: 2.0.1 -> 2.1.1
Date: Fri, 13 Jun 2025 21:02:45 +0000
Message-ID: <416125.rc2146088983@nixpkgs.nixlore.dev>
In-Reply-To: <416125.patch.51e122fe488c@nixpkgs.nixlore.dev>
References: <416125@nixpkgs.nixlore.dev> <416125.patch.51e122fe488c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416125#discussion_r2146088983
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "prov";
> -  version = "2.0.1";
> +  version = "2.0.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
And other related changes.
