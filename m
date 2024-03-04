From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Mon, 04 Mar 2024 04:34:46 +0000
Message-ID: <293107.rc1510578083@nixpkgs.nixlore.dev>
In-Reply-To: <293107.r1913358909@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.r1913358909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1510578083
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalene/package.nix b/pkgs/by-name/sc/scalene/package.nix
> @@ -0,0 +1,48 @@
> +{ lib

This file appears to be a virtual copy of `python-modules/scalene/default.nix`, so consider deleting it and in `top-level/all-packages.nix` and then applying `toPythonApplication` to it in `top-level/all-packages.nix`.
