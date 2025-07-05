From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: disable test that segfaults on Darwin
Date: Sat, 05 Jul 2025 23:09:11 +0000
Message-ID: <422742.rc2187820120@nixpkgs.nixlore.dev>
In-Reply-To: <422742.rc2187789890@nixpkgs.nixlore.dev>
References: <422742@nixpkgs.nixlore.dev> <422742.rc2187789890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422742#discussion_r2187820120
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
> @@ -2,6 +2,7 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  stdenv,

No worries. Done.
