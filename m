From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.coinmetrics-api-client: 2023.11.13.14 -> 2023.11.27.17
Date: Thu, 30 Nov 2023 19:51:00 +0000
Message-ID: <271152.rc1411190475@nixpkgs.nixlore.dev>
In-Reply-To: <271152.rc1411053770@nixpkgs.nixlore.dev>
References: <271152@nixpkgs.nixlore.dev> <271152.rc1411053770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271152#discussion_r1411190475
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
> @@ -64,7 +63,6 @@ buildPythonPackage rec {
>          pandas
>        ];
>      };
> -    updateScript = nix-update-script { };

>Without this, will the package still continue to receive automatic updates?

Yes, it will. r-ryantm, `nix-update` and batch updating will continue to work.
