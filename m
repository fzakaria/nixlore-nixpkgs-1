From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mwparserfromhell: 0.6.5 -> 0.6.6
Date: Tue, 09 Jan 2024 18:06:36 +0000
Message-ID: <279740.rc1446436268@nixpkgs.nixlore.dev>
In-Reply-To: <279740.patch.b49fe2875610@nixpkgs.nixlore.dev>
References: <279740@nixpkgs.nixlore.dev> <279740.patch.b49fe2875610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279740#discussion_r1446436268
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwparserfromhell/default.nix b/pkgs/development/python-modules/mwparserfromhell/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mwparserfromhell";
> -  version = "0.6.5";
> +  version = "0.6.6";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
