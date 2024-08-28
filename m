From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:04:26 +0000
Message-ID: <336290.rc1734043457@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734031946@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734031946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734043457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,34 +1,41 @@
> [...]
>    fetchurl,
>    writeText,
> -  xcbuild,
>    python,
>    buildPythonPackage,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  stdenv,

This I was not sure about. I would be fine with having it a the top of you prefer.
I don't know if there is any guideline for this specific item.
