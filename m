From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 18:59:03 +0000
Message-ID: <382369.rc1957174789@nixpkgs.nixlore.dev>
In-Reply-To: <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev> <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#discussion_r1957174789
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
> @@ -124,21 +124,6 @@ with self; with elmLib; {
> [...]
> -      meta = with lib; nodePkgs."elm-land".meta // {
> -        description = "Production-ready framework for building Elm applications";
> -        homepage = "https://elm.land/";
> -        license = licenses.bsd3;
> -        maintainers = [ maintainers.zupo ];
> -      };
> -    }
> -    );

I think it would be fair to add alias in here.
