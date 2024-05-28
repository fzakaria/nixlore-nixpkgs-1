From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.import-expression: mark >=3.12 python versions as broken
Date: Tue, 28 May 2024 04:27:03 +0000
Message-ID: <315235.rc1616563953@nixpkgs.nixlore.dev>
In-Reply-To: <315235.patch.203f1ead6a20@nixpkgs.nixlore.dev>
References: <315235@nixpkgs.nixlore.dev> <315235.patch.203f1ead6a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315235#discussion_r1616563953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>        mit
>        psfl
>      ];
> +    broken = pythonAtLeast "3.12";

Can you link to an upstream issue?
