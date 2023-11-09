From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nettigo-air-monitor: refactor
Date: Thu, 09 Nov 2023 13:38:24 +0000
Message-ID: <266425.rc1388013679@nixpkgs.nixlore.dev>
In-Reply-To: <266425.patch.74cfdda9ee7a@nixpkgs.nixlore.dev>
References: <266425@nixpkgs.nixlore.dev> <266425.patch.74cfdda9ee7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266425#discussion_r1388013679
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nettigo-air-monitor/default.nix b/pkgs/development/python-modules/nettigo-air-monitor/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "nettigo-air-monitor";
> -  version = "2.2.0";
> +  version = "2.2.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
https://github.com/bieniu/nettigo-air-monitor/blob/727b9f2f23b81de266534db360c94b49afde4134/setup.py#L24
