From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pydyf: 0.8.0 -> 0.9.0
Date: Thu, 07 Mar 2024 15:11:14 +0000
Message-ID: <291592.rc1516332304@nixpkgs.nixlore.dev>
In-Reply-To: <291592.patch.52a2b64813f0@nixpkgs.nixlore.dev>
References: <291592@nixpkgs.nixlore.dev> <291592.patch.52a2b64813f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291592#discussion_r1516332304
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pydyf";
> -  version = "0.8.0";
> +  version = "0.9.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
