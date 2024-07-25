From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charmcraft: 2.7.0 -> 3.1.1
Date: Thu, 25 Jul 2024 08:36:23 +0000
Message-ID: <329849.rc1691063988@nixpkgs.nixlore.dev>
In-Reply-To: <329849.patch.53dede428741@nixpkgs.nixlore.dev>
References: <329849@nixpkgs.nixlore.dev> <329849.patch.53dede428741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329849#discussion_r1691063988
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -65,19 +63,19 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    setuptools # see substituteInPlace above
>      snap-helpers
>      tabulate
>      urllib3
>    ];
>  
> -  build-system = with python.pkgs; [ setuptools ];
> +  build-system = with python.pkgs; [ setuptools-scm ];

```suggestion
  build-system = with python.pkgs; [
    setuptools
    setuptools-scm
  ];
```
ditto
