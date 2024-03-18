From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Mon, 18 Mar 2024 12:30:55 +0000
Message-ID: <279891.rc1528451353@nixpkgs.nixlore.dev>
In-Reply-To: <279891.rc1527635927@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.rc1527635927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1528451353
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv, testers, rosa, go }:

fixed. thank you!
