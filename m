From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.hvac: 1.2.1 -> 2.0.0
Date: Tue, 07 Nov 2023 15:36:35 +0000
Message-ID: <265843.rc1385121566@nixpkgs.nixlore.dev>
In-Reply-To: <265843.patch.dbff1f0b64f9@nixpkgs.nixlore.dev>
References: <265843@nixpkgs.nixlore.dev> <265843.patch.dbff1f0b64f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265843#discussion_r1385121566
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hvac/default.nix b/pkgs/development/python-modules/hvac/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "hvac";
> -  version = "1.2.1";
> +  version = "2.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/hvac/hvac/blob/91610440581bbb543f1eff02650f1a996f263e4c/pyproject.toml#L37
