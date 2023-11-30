From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 08:53:38 +0000
Message-ID: <271025.rc1410347135@nixpkgs.nixlore.dev>
In-Reply-To: <271025.patch.0835f4bc1f70@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev> <271025.patch.0835f4bc1f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#discussion_r1410347135
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
> @@ -3,24 +3,30 @@
> [...]
> +, setuptools
>  }:
>  buildPythonPackage rec {
>    pname = "python-ipware";
> -  version = "0.9.0";
> -  format = "setuptools";
> +  version = "2.0.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
