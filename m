From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: overridable platform
Date: Wed, 11 Sep 2024 21:22:24 +0000
Message-ID: <310385.rc1755644393@nixpkgs.nixlore.dev>
In-Reply-To: <310385.rc1755589455@nixpkgs.nixlore.dev>
References: <310385@nixpkgs.nixlore.dev> <310385.rc1755589455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310385#discussion_r1755644393
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3692,6 +3692,8 @@ with pkgs;
>  
>    deterministic-uname = callPackage ../build-support/deterministic-uname { };
>  
> +  deterministic-host-uname = deterministic-uname.override { forPlatform = stdenv.hostPlatform; };

Fixed in #341256 341256
