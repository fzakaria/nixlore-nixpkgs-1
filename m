From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Mon, 02 Sep 2024 00:00:34 +0000
Message-ID: <333221.rc1740219533@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1735438851@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1735438851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1740219533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -51,17 +59,14 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "blis" ];
>  
> -  passthru = {
> -    # Do not update to BLIS 0.9.x until the following issue is resolved:
> -    # https://github.com/explosion/thinc/issues/771#issuecomment-1255825935

Actually upstream removed it in https://github.com/explosion/thinc/commit/efda3b4e8f4bf7d8518d562feeb3321ae4920309 so this should be fine.
