From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pom: init at unstable-2024-04-29
Date: Wed, 01 May 2024 15:26:31 +0000
Message-ID: <308051.rc1586422626@nixpkgs.nixlore.dev>
In-Reply-To: <308051.rc1586148581@nixpkgs.nixlore.dev>
References: <308051@nixpkgs.nixlore.dev> <308051.rc1586148581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308051#discussion_r1586422626
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pom/package.nix b/pkgs/by-name/po/pom/package.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "pom";
> +  version = "unstable-2024-04-29";

Thank you!
