From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.colorcet: change to use pyproject
Date: Tue, 02 Apr 2024 12:39:16 +0000
Message-ID: <300924.rc1547802271@nixpkgs.nixlore.dev>
In-Reply-To: <300924.rc1547785547@nixpkgs.nixlore.dev>
References: <300924@nixpkgs.nixlore.dev> <300924.rc1547785547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300924#discussion_r1547802271
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorcet/default.nix b/pkgs/development/python-modules/colorcet/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>      pyct
>    ];
>  
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];

Done!
