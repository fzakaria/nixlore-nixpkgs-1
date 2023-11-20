From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Mon, 20 Nov 2023 16:27:16 +0000
Message-ID: <268633.rc1399457459@nixpkgs.nixlore.dev>
In-Reply-To: <268633.rc1398806834@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.rc1398806834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1399457459
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -9,19 +18,18 @@ buildPythonPackage rec {
>      hash = "sha256-zAHemJLfp9G8mAPasoiS/q0XfwGCyB20c2CiQOrXeP8=";
>    };
>  
> -  propagatedBuildInputs = [ numpy matplotlib ];
> +  propagatedBuildInputs = [ matplotlib numpy pytest ];

Could you share the rationale, @natsukium? I'm unaware of the difference.
