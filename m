From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textx: 3.0.0 -> 4.0.1
Date: Mon, 29 Jul 2024 21:23:54 +0000
Message-ID: <330047.rc1695981540@nixpkgs.nixlore.dev>
In-Reply-To: <330047.patch.5d705a6a3bc2@nixpkgs.nixlore.dev>
References: <330047@nixpkgs.nixlore.dev> <330047.patch.5d705a6a3bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330047#discussion_r1695981540
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/tests.nix b/pkgs/development/python-modules/textx/tests.nix
> @@ -43,6 +46,7 @@ buildPythonPackage {
>    ];
>  
>    pytestFlagsArray = [ "tests/functional" ];
> +  disabledTests = [ "test_examples" ];

Please add a comment here explaining why this one is disabled
