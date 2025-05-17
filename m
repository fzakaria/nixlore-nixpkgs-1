From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-photos-library-api: fix failing tests on Darwin
Date: Sat, 17 May 2025 14:50:02 +0000
Message-ID: <407800.rc2094141714@nixpkgs.nixlore.dev>
In-Reply-To: <407800.patch.7a51e0487adb@nixpkgs.nixlore.dev>
References: <407800@nixpkgs.nixlore.dev> <407800.patch.7a51e0487adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407800#discussion_r2094141714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-photos-library-api/default.nix b/pkgs/development/python-modules/google-photos-library-api/default.nix
> @@ -2,6 +2,7 @@
>    aiohttp,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  stdenv,

The others are alphabetically ordered.
