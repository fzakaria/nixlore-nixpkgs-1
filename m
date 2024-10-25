From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update py3dns
Date: Fri, 25 Oct 2024 18:11:17 +0000
Message-ID: <351242.rc1817164167@nixpkgs.nixlore.dev>
In-Reply-To: <351242.patch.ca235391cf02@nixpkgs.nixlore.dev>
References: <351242@nixpkgs.nixlore.dev> <351242.patch.ca235391cf02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351242#discussion_r1817164167
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dns/default.nix b/pkgs/development/python-modules/py3dns/default.nix
> @@ -2,24 +2,20 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "py3dns";
> -  version = "3.2.1";
> -  format = "setuptools";
> +  version = "4.0.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
