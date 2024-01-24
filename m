From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Wed, 24 Jan 2024 23:16:48 +0000
Message-ID: <279790.rc1465658964@nixpkgs.nixlore.dev>
In-Reply-To: <279790.rc1465657539@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.rc1465657539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1465658964
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "powersploit";
> +  version = "unstable-2020-08-22";

Alright, thanks, @kirillrdy should the commit and PR messages be updated accordingly?
