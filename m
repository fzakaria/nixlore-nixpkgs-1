From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qpsolvers: refactor and add solvers clarabel and cvxopt
Date: Wed, 07 Feb 2024 20:59:01 +0000
Message-ID: <286802.rc1482088563@nixpkgs.nixlore.dev>
In-Reply-To: <286802.rc1481209346@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev> <286802.rc1481209346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802#discussion_r1482088563
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -24,28 +30,38 @@ buildPythonPackage rec {
> [...]
> +    clarabel
> +    cvxopt
> +    daqp
> +    ecos
> +    osqp
> +    quadprog
> +    scs
>    ];

i don't see the benefit for creating a key for each solver when they can already be accessed by the package name.
