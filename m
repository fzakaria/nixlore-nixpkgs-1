From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 05:17:48 +0000
Message-ID: <351902.rc1827202767@nixpkgs.nixlore.dev>
In-Reply-To: <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827202767
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -175,7 +175,7 @@ buildPythonPackage rec {
>        for interchange between graphics applications.
>      '';
>      homepage = "https://openusd.org/";
> -    license = lib.licenses.asl20;
> +    license = lib.licenses.tost;
>      maintainers = with lib.maintainers; [ shaddydc ];

Given that you're familiar with the drv, you might want to add yourself as maintainer @gador
