From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymatting: refactor
Date: Mon, 29 Jan 2024 08:42:52 +0000
Message-ID: <284229.rc1469245388@nixpkgs.nixlore.dev>
In-Reply-To: <284229.rc1468519354@nixpkgs.nixlore.dev>
References: <284229@nixpkgs.nixlore.dev> <284229.rc1468519354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284229#discussion_r1469245388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
> @@ -20,7 +21,9 @@ buildPythonPackage rec {
>      hash = "sha256-wHCTqcBvVN/pTXH3iW57DPpMEsnehutRQB5NaugS6Zs=";
>    };
>  
> -  patches = [ ./01-kdtree-signature.patch ];

Yes, file should be deleted. Thanks
