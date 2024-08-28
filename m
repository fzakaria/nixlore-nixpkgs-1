From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-strict: remove with lib for meta
Date: Wed, 28 Aug 2024 09:57:33 +0000
Message-ID: <335446.rc1734369316@nixpkgs.nixlore.dev>
In-Reply-To: <335446.rc1727096081@nixpkgs.nixlore.dev>
References: <335446@nixpkgs.nixlore.dev> <335446.rc1727096081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335446#discussion_r1734369316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-strict/default.nix b/pkgs/development/python-modules/array-api-strict/default.nix
> @@ -37,13 +36,11 @@ buildPythonPackage rec {
>      "test_environment_variables"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };

Yep, that's correct. There is already a default update script.
