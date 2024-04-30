From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.3 -> 4.8.6
Date: Tue, 30 Apr 2024 15:53:53 +0000
Message-ID: <305047.rc1585099031@nixpkgs.nixlore.dev>
In-Reply-To: <305047.patch.873139fda339@nixpkgs.nixlore.dev>
References: <305047@nixpkgs.nixlore.dev> <305047.patch.873139fda339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305047#discussion_r1585099031
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -121,5 +122,13 @@ buildPythonPackage rec {
>      changelog = "https://github.com/devitocodes/devito/releases/tag/v${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ atila ];
> +    broken =

I think it would be good to just disable the test, but okay.
