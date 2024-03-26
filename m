From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llama-index-readers-file: 0.1.7 -> 0.1.12
Date: Tue, 26 Mar 2024 01:06:30 +0000
Message-ID: <298992.rc1538459996@nixpkgs.nixlore.dev>
In-Reply-To: <298992.patch.c321c6c85940@nixpkgs.nixlore.dev>
References: <298992@nixpkgs.nixlore.dev> <298992.patch.c321c6c85940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298992#discussion_r1538459996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-readers-file/default.nix b/pkgs/development/python-modules/llama-index-readers-file/default.nix
> @@ -1,27 +1,30 @@
> [...]
> +, striprtf
>  }:
>  
>  buildPythonPackage rec {
>    pname = "llama-index-readers-file";
> -  version = "0.1.7";
> -
> -  inherit (llama-index-core) src meta;

So llama-index-readers-file doesn't have to be kept in sync with llama-index-core?
