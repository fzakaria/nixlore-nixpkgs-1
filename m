From: "jaki161" <jaki161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: init at 1.1
Date: Tue, 05 Mar 2024 21:51:49 +0000
Message-ID: <291384.rc1513543683@nixpkgs.nixlore.dev>
In-Reply-To: <291384.rc1513192617@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev> <291384.rc1513192617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384#discussion_r1513543683
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGo122Module, fetchFromGitLab }:
> +let
> +  pname = "invidious-router";
> +  version = "1.0";

This is because I initially used pname a few times (see @AndersonTorres review). I don't believe this does any harm or makes anything harder to read though, so I'd prefer to not address this.
