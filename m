From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wsgi-intercept: disable failing tests
Date: Mon, 27 Nov 2023 11:51:30 +0000
Message-ID: <269161.rc1406049490@nixpkgs.nixlore.dev>
In-Reply-To: <269161.rc1405398167@nixpkgs.nixlore.dev>
References: <269161@nixpkgs.nixlore.dev> <269161.rc1405398167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269161#discussion_r1406049490
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgi-intercept/default.nix b/pkgs/development/python-modules/wsgi-intercept/default.nix
> @@ -36,6 +41,8 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> +    "test_urllib3"

ok, will do.
