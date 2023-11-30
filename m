From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 01:27:57 +0000
Message-ID: <271025.rc1410051617@nixpkgs.nixlore.dev>
In-Reply-To: <271025.patch.0835f4bc1f70@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev> <271025.patch.0835f4bc1f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#discussion_r1410051617
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
> @@ -3,24 +3,30 @@
> [...]
>  , unittestCheckHook
> +, setuptools
>  }:
>  buildPythonPackage rec {
>    pname = "python-ipware";
> -  version = "0.9.0";
> -  format = "setuptools";
> +  version = "2.0.0";

I can't check from here, but are there any dependencies on python-ipware and do they still work after this bump?
