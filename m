From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-strict: remove with lib for meta
Date: Thu, 22 Aug 2024 13:47:24 +0000
Message-ID: <335446.rc1727096081@nixpkgs.nixlore.dev>
In-Reply-To: <335446.patch.8525a6907680@nixpkgs.nixlore.dev>
References: <335446@nixpkgs.nixlore.dev> <335446.patch.8525a6907680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335446#discussion_r1727096081
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-strict/default.nix b/pkgs/development/python-modules/array-api-strict/default.nix
> @@ -37,13 +36,11 @@ buildPythonPackage rec {
>      "test_environment_variables"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };

Why?
