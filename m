From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Sat, 06 Jul 2024 16:28:26 +0000
Message-ID: <324499.rc1667390101@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1667390101
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, pkgs

(almost) never use `pkgs`.
