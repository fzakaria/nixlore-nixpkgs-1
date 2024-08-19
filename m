From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.notobuilder: init at 0-unstable-2024-08-03
Date: Mon, 19 Aug 2024 20:38:59 +0000
Message-ID: <333709.rc1722323576@nixpkgs.nixlore.dev>
In-Reply-To: <333709.rc1720930611@nixpkgs.nixlore.dev>
References: <333709@nixpkgs.nixlore.dev> <333709.rc1720930611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333709#discussion_r1722323576
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paintcompiler/default.nix b/pkgs/development/python-modules/paintcompiler/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-dmVBQUUyFc71zq8fXBQ4ii/llrGdtUCOponCzSeut6g=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    fonttools
> +    black

Because it can decompile COLR tables to python files and format these with black.
