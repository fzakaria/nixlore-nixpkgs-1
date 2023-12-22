From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-lsp-black: 1.3.0 -> 2.0.0
Date: Fri, 22 Dec 2023 14:44:40 +0000
Message-ID: <275996.rc1435128085@nixpkgs.nixlore.dev>
In-Reply-To: <275996.patch.501f5f28b9b5@nixpkgs.nixlore.dev>
References: <275996@nixpkgs.nixlore.dev> <275996.patch.501f5f28b9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275996#discussion_r1435128085
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "python-lsp-black";
> -  version = "1.3.0";
> +  version = "2.0.0";
>    format = "setuptools";
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/python-lsp/python-lsp-black/blob/744296948badb2ba8db4d5280555d614e095364a/setup.cfg#L25
