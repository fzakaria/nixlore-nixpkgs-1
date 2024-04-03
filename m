From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages_5.mivisionx: fix build
Date: Wed, 03 Apr 2024 11:50:18 +0000
Message-ID: <300257.rc1549578714@nixpkgs.nixlore.dev>
In-Reply-To: <300257.patch.91319cde130a@nixpkgs.nixlore.dev>
References: <300257@nixpkgs.nixlore.dev> <300257.patch.91319cde130a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300257#discussion_r1549578714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
> @@ -313,6 +313,8 @@ in rec {
>          rev = "640d7ee1917fcd3b6a5271aa6cf4576bccc7c5fb";
>          sha256 = "sha256-T52whJ7nZi8jerJaZtYInC2YDN0QM+9tUDqiNr6IsNY=";
>        };
> +
> +      patches = [ ./0001-Compile-transupp.c-as-part-of-the-library.patch ];

same as above
