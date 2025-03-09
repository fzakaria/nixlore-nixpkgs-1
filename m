From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylance: 0.23.2 -> 0.24.0
Date: Sun, 09 Mar 2025 19:23:45 +0000
Message-ID: <388444.rc1986400178@nixpkgs.nixlore.dev>
In-Reply-To: <388444.rc1986399983@nixpkgs.nixlore.dev>
References: <388444@nixpkgs.nixlore.dev> <388444.rc1986399983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388444#discussion_r1986400178
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
> @@ -122,8 +119,6 @@ buildPythonPackage rec {
>        "test_iter_over_dataset_fixed_size_lists"
>      ];
>  
> -  passthru.updateScript = nix-update-script { };

It is the default for all packages using `buildPython{Package,Application}`.
