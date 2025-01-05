From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wandb: skip failing tests
Date: Sun, 05 Jan 2025 21:40:24 +0000
Message-ID: <371094.rc1903344541@nixpkgs.nixlore.dev>
In-Reply-To: <371094.rc1903290503@nixpkgs.nixlore.dev>
References: <371094@nixpkgs.nixlore.dev> <371094.rc1903290503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371094#discussion_r1903344541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -46,6 +46,12 @@ buildPythonPackage rec {
>      hash = "sha256-Szfr0lraQFmw3J4Ik+cN3l34NIUymgaO8EWA5wiSpl0=";
>    };
>  
> +  postPatch = ''

No, it's in build-system.
