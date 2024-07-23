From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensuperclone: init at 2.4.1
Date: Tue, 23 Jul 2024 00:45:40 +0000
Message-ID: <279900.rc1687284511@nixpkgs.nixlore.dev>
In-Reply-To: <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev> <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900#discussion_r1687284511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensuperclone/package.nix b/pkgs/by-name/op/opensuperclone/package.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, unixtools
> +, wrapGAppsHook

Fix this parameter
