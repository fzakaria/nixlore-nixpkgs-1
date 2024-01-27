From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymatting: refactor
Date: Sat, 27 Jan 2024 16:28:49 +0000
Message-ID: <284229.rc1468519354@nixpkgs.nixlore.dev>
In-Reply-To: <284229.patch.f6c98e0c6d57@nixpkgs.nixlore.dev>
References: <284229@nixpkgs.nixlore.dev> <284229.patch.f6c98e0c6d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284229#discussion_r1468519354
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
> @@ -20,7 +21,9 @@ buildPythonPackage rec {
>      hash = "sha256-wHCTqcBvVN/pTXH3iW57DPpMEsnehutRQB5NaugS6Zs=";
>    };
>  
> -  patches = [ ./01-kdtree-signature.patch ];

Also remove the patch file?
