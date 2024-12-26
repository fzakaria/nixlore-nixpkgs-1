From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odds: init at 1.2
Date: Thu, 26 Dec 2024 10:05:52 +0000
Message-ID: <368180.rc1897813792@nixpkgs.nixlore.dev>
In-Reply-To: <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
References: <368180@nixpkgs.nixlore.dev> <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368180#discussion_r1897813792
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  menhir,
> +  cmdliner,
> +}:
> +buildDunePackage rec {
> +  pname = "odds";
> +  version = "1.2";
> +
> +  duneVersion = "3";

This is the default, please remove
