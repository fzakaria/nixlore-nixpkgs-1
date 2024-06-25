From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 12:05:05 +0000
Message-ID: <322042.rc1652680574@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1650768755@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1650768755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1652680574
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -10,13 +11,21 @@
> [...]
> +  torchvision,
> +  webdataset,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "ffcv";
>    version = "1.0.0";
>    format = "setuptools";

Oh, yes, you're right, my thinking just hadn't caught up with the typing...
