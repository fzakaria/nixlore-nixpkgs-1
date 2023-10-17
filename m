From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyeclib: unstable-2022-03-11 -> 1.6.1
Date: Tue, 17 Oct 2023 12:55:47 +0000
Message-ID: <261572.rc1362069126@nixpkgs.nixlore.dev>
In-Reply-To: <261572.rc1361812575@nixpkgs.nixlore.dev>
References: <261572@nixpkgs.nixlore.dev> <261572.rc1361812575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261572#discussion_r1362069126
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
> @@ -1,14 +1,23 @@
> [...]
> +, pytestCheckHook
> +}:
>  
>  buildPythonPackage rec {
>    pname = "pyeclib";
> -  version = "unstable-2022-03-11";
> +  version = "1.6.1";
> +  pyproject = true;

`pyproject = true` can (and might be preferred to) be used with legacy projects, see https://github.com/NixOS/nixpkgs/issues/253154
