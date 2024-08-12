From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy-groupies: init at 0.11.2
Date: Mon, 12 Aug 2024 08:25:19 +0000
Message-ID: <332158.rc1713349924@nixpkgs.nixlore.dev>
In-Reply-To: <332158.rc1713102734@nixpkgs.nixlore.dev>
References: <332158@nixpkgs.nixlore.dev> <332158.rc1713102734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332158#discussion_r1713349924
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytestCheckHook
> +    numba
> +    pandas
> +  ];
> +
> +  pythonImportsCheck = [ "numpy_groupies" ];
> +
> +  passthru.updateScript = gitUpdater { tagPrefix = "v"; };

Sorry for the breakage.
I've fixed it by https://github.com/NixOS/nixpkgs/pull/334084, thank you.
