From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hujsonfmt: init at 0-unstable-2022-12-23
Date: Sat, 06 Apr 2024 00:38:10 +0000
Message-ID: <301395.rc1554453838@nixpkgs.nixlore.dev>
In-Reply-To: <301395.rc1554425972@nixpkgs.nixlore.dev>
References: <301395@nixpkgs.nixlore.dev> <301395.rc1554425972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301395#discussion_r1554453838
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hujsonfmt/package.nix b/pkgs/by-name/hu/hujsonfmt/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +let
> +  version = "0-2022-12-23";

Didn't give it much thought, another package I patterned this after did the same thing. I've moved it inside now.
