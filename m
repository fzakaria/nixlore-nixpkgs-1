From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 18:05:45 +0000
Message-ID: <406283.rc2085189893@nixpkgs.nixlore.dev>
In-Reply-To: <406283.rc2085166323@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.rc2085166323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085189893
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -33,6 +35,14 @@ buildPythonPackage rec {
>      setuptools
>    ];
>  
> +  dependencies = [

Noted! This builds without `typing-extensions` from Python 3.13 onward, so technically you are right that this is needed.
