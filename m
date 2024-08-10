From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Sat, 10 Aug 2024 02:32:04 +0000
Message-ID: <330695.rc1712495832@nixpkgs.nixlore.dev>
In-Reply-To: <330695.patch.2736355cf94a@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.patch.2736355cf94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1712495832
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -4,14 +4,17 @@
> [...]
> +  libcdio,
> +  libiconv,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pycdio";
>    version = "2.1.1";

We should probably bump to the current Git HEAD, which contains the `substituteInPlace` and another test fix.
