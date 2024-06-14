From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 15:29:23 +0000
Message-ID: <319711.rc1639996966@nixpkgs.nixlore.dev>
In-Reply-To: <319711.rc1639838152@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.rc1639838152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1639996966
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -117,8 +189,9 @@ let
>          "8.7"
>          "8.9"
>          "9.0"
> +        "9.0a"
>        ];
> -      ptx = lists.map (x: "${x}+PTX") real;
> +      ptx = map (x: "${x}+PTX") real;

Resolved in https://github.com/NixOS/nixpkgs/pull/319711/commits/269ed33e57ec379e822890ad1f9e879337045443
