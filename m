From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.optuna: 3.4.0 -> 3.5.0
Date: Thu, 21 Dec 2023 06:50:31 +0000
Message-ID: <275773.rc1433618259@nixpkgs.nixlore.dev>
In-Reply-To: <275773.patch.237011e6d8a5@nixpkgs.nixlore.dev>
References: <275773@nixpkgs.nixlore.dev> <275773.patch.237011e6d8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275773#discussion_r1433618259
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
> @@ -77,7 +77,6 @@ buildPythonPackage rec {
>        catboost
>        cma
>        distributed
> -      fastai

you can also remove `fastai` from args
