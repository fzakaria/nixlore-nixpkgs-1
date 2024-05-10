From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tidalapi: fix build error; python3Packages.mpegdash: init at 0.4.0
Date: Fri, 10 May 2024 00:54:31 +0000
Message-ID: <310439.rc1596134310@nixpkgs.nixlore.dev>
In-Reply-To: <310439.patch.f10f3f4fed28@nixpkgs.nixlore.dev>
References: <310439@nixpkgs.nixlore.dev> <310439.patch.f10f3f4fed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310439#discussion_r1596134310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -17,26 +20,24 @@ buildPythonPackage rec {
> [...]
>      python-dateutil
> +    mpegdash
> +    isodate
> +    ratelimit
> +    typing-extensions
>    ];
>  
> -  doCheck = false; # tests require internet access

the tests in the github source all require internet access, so this line should not be removed.
