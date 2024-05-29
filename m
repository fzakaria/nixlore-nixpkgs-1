From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.import-expression: mark >=3.12 python versions as broken
Date: Wed, 29 May 2024 02:11:31 +0000
Message-ID: <315235.rc1618083793@nixpkgs.nixlore.dev>
In-Reply-To: <315235.rc1616563953@nixpkgs.nixlore.dev>
References: <315235@nixpkgs.nixlore.dev> <315235.rc1616563953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315235#discussion_r1618083793
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>        mit
>        psfl
>      ];
> +    broken = pythonAtLeast "3.12";

No, but this is caused by a failed test when building for 3.12
![image](https://github.com/NixOS/nixpkgs/assets/82718618/4b0b809c-a94d-4bbf-a829-df35a7004c58)
