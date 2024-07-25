From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensuperclone: init at 2.4.1
Date: Thu, 25 Jul 2024 17:54:20 +0000
Message-ID: <279900.rc1691897119@nixpkgs.nixlore.dev>
In-Reply-To: <279900.rc1687284511@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev> <279900.rc1687284511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900#discussion_r1691897119
X-GitHub-Login: TomaSajt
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

Fixed, thanks
