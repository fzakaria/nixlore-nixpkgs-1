From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Mon, 20 Nov 2023 08:37:47 +0000
Message-ID: <268633.rc1398813656@nixpkgs.nixlore.dev>
In-Reply-To: <268633.patch.c5a900825e8b@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.patch.c5a900825e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1398813656
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -9,19 +18,18 @@ buildPythonPackage rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "DEAP is a novel evolutionary computation framework for rapid prototyping and testing of ideas.";
>      homepage = "https://github.com/DEAP/deap";
>      license = licenses.lgpl3;
> -    maintainers = with maintainers; [ psyanticy ];
> +    maintainers = with maintainers; [ getpsyched psyanticy ];

Please add yourself to maintainers in a separate commit, `python311Packages.deap: add getpsyched as maintainers` because it is not related to the fix.
