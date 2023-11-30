From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 12:30:07 +0000
Message-ID: <271025.rc1410604849@nixpkgs.nixlore.dev>
In-Reply-To: <271025.rc1410051617@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev> <271025.rc1410051617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#discussion_r1410604849
X-GitHub-Login: leona-ya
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

Paperless seems to be the only tool using it. Also nixpkgs-review runs fine
