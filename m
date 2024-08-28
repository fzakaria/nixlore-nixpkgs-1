From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:25:22 +0000
Message-ID: <336290.rc1734064846@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734058449@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734058449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734064846
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,34 +1,41 @@
> [...]
>    stdenv,
> -  fetchFromGitHub,
> -  fetchpatch,
>    fetchurl,
>    writeText,
> -  xcbuild,
>    python,
>    buildPythonPackage,

Hmmm

![image](https://github.com/user-attachments/assets/28efbff6-a6e9-4106-9dd8-c89069d2ceea)
