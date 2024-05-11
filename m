From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: fix/skip failing darwin tests
Date: Sat, 11 May 2024 21:01:22 +0000
Message-ID: <310829.rc1597507119@nixpkgs.nixlore.dev>
In-Reply-To: <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
References: <310829@nixpkgs.nixlore.dev> <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310829#discussion_r1597507119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -103,6 +108,8 @@ buildPythonPackage rec {
>      "accelerate"
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

Maybe it would be nice to add a comment explaining why this is needed?
