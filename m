From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pcbnewtransition: rename from pcbnew-transition
Date: Thu, 21 Mar 2024 21:11:01 +0000
Message-ID: <297029.rc1534688083@nixpkgs.nixlore.dev>
In-Reply-To: <297029.rc1534634736@nixpkgs.nixlore.dev>
References: <297029@nixpkgs.nixlore.dev> <297029.rc1534634736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297029#discussion_r1534688083
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcbnew-transition/default.nix b/pkgs/development/python-modules/pcbnew-transition/default.nix
> @@ -6,14 +6,15 @@
>  , versioneer
>  }:
>  buildPythonPackage rec {
> -  pname = "pcbnewTransition";
> +  pname = "pcbnew-transition";

you are correct. I will rename it.
