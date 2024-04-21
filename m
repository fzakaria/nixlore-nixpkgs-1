From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2024-04-18 - minor updates
Date: Sun, 21 Apr 2024 14:44:02 +0000
Message-ID: <305152.rc1573789930@nixpkgs.nixlore.dev>
In-Reply-To: <305152@nixpkgs.nixlore.dev>
References: <305152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305152#discussion_r1573789930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trio-asyncio/default.nix b/pkgs/development/python-modules/trio-asyncio/default.nix
> @@ -43,16 +44,18 @@ buildPythonPackage rec {
> [...]
>      pytest-trio
>      pytestCheckHook
>    ];
>  
> -  disabledTestPaths = [
> -    "tests/python" # tries to import internal API test.test_asyncio
> +  disabledTests = [
> +    #"test_trio_asyncio_cancel_direct"

leftover?
