From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Mon, 25 Mar 2024 20:40:16 +0000
Message-ID: <295653.rc1538208696@nixpkgs.nixlore.dev>
In-Reply-To: <295653.rc1523849284@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.rc1523849284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1538208696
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

Ah gotcha, thanks for sending this chat! I don't always check matrix... I see the issue now -- i think it's fine to do whatever here and leave a little comment explaining the situation
