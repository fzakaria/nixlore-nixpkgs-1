From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 20:04:17 +0000
Message-ID: <295653.rc1523849284@nixpkgs.nixlore.dev>
In-Reply-To: <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523849284
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -104,6 +112,13 @@ in buildPythonPackage rec {
>      "numba"
>    ];
>  
> +  passthru.testers.cuda-detect =

why not put this in `passthru.tests`?
