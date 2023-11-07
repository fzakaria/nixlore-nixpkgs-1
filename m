From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.guppy3: 3.1.4 -> 3.1.4.post1
Date: Tue, 07 Nov 2023 15:51:39 +0000
Message-ID: <265832.rc1385151258@nixpkgs.nixlore.dev>
In-Reply-To: <265832.patch.ab1ba404708a@nixpkgs.nixlore.dev>
References: <265832@nixpkgs.nixlore.dev> <265832.patch.ab1ba404708a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265832#discussion_r1385151258
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "guppy3";
> -  version = "3.1.4";
> +  version = "3.1.4.post1";
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/zhuyifei1999/guppy3/blob/ed63cb8344cc0af001ebcffc44a208511f92d707/setup.py#L61
