From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.correctionlib: fix build
Date: Sun, 11 Feb 2024 20:37:58 +0000
Message-ID: <288112.rc1485660387@nixpkgs.nixlore.dev>
In-Reply-To: <288112.rc1485658972@nixpkgs.nixlore.dev>
References: <288112@nixpkgs.nixlore.dev> <288112.rc1485658972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288112#discussion_r1485660387
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/correctionlib/default.nix b/pkgs/development/python-modules/correctionlib/default.nix
> @@ -2,6 +2,7 @@
>  , buildPythonPackage
>  , fetchPypi
>  , cmake
> +, fsspec

Ah, good catch! fixed.
