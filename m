From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-photos-library-api: fix failing tests on Darwin
Date: Sat, 17 May 2025 16:55:20 +0000
Message-ID: <407800.rc2094166789@nixpkgs.nixlore.dev>
In-Reply-To: <407800.rc2094141714@nixpkgs.nixlore.dev>
References: <407800@nixpkgs.nixlore.dev> <407800.rc2094141714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407800#discussion_r2094166789
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-photos-library-api/default.nix b/pkgs/development/python-modules/google-photos-library-api/default.nix
> @@ -2,6 +2,7 @@
>    aiohttp,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  stdenv,

Fixed.
