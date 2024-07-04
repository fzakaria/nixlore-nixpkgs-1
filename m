From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 04 Jul 2024 22:21:06 +0000
Message-ID: <297434.rc1666090021@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.45b9a98849ac@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.45b9a98849ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1666090021
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,24 +1,29 @@
> [...]
>      owner = "fairyglade";
>      repo = "ly";
> -    rev = "v${version}";
> -    hash = "sha256-78XD6DK9aQi8hITWJWnFZ3U9zWTcuw3vtRiU3Lhu7O4=";
> -    fetchSubmodules = true;
> +    rev = "v1.0.0";
> +    hash = "sha256-IwZ9QWVrQz/DIIcR4XOW5q54gYDFn5prmujnS3sSquc=";
>    };

Expose `nixosTests.ly` in `passthru.tests`
