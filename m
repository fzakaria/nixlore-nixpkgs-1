From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.reuse: make a python library
Date: Mon, 04 Dec 2023 16:53:47 +0000
Message-ID: <267527.rc1414201626@nixpkgs.nixlore.dev>
In-Reply-To: <267527.patch.96c1f0e79832@nixpkgs.nixlore.dev>
References: <267527@nixpkgs.nixlore.dev> <267527.patch.96c1f0e79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267527#discussion_r1414201626
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12274,6 +12274,8 @@ self: super: with self; {
>  
>    rethinkdb = callPackage ../development/python-modules/rethinkdb { };
>  
> +  reuse = callPackage ../development/python-modules/reuse { };

This is not properly sorted. This line should be under `returns`.
