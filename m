From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sun, 08 Jun 2025 04:55:21 +0000
Message-ID: <393261.rc2134410894@nixpkgs.nixlore.dev>
In-Reply-To: <393261.rc2117152135@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.rc2117152135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2134410894
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -112,8 +139,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>      pytest-xdist
>      pytest-timeout
> +    hypothesis
>    ];
>  
> +  doCheck = false; # test are hanging

no it does not solve the issue
