From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spectra: 0.0.11 -> 0.1.0
Date: Sat, 22 Feb 2025 23:14:31 +0000
Message-ID: <381875.rc1966622266@nixpkgs.nixlore.dev>
In-Reply-To: <381875.rc1964492899@nixpkgs.nixlore.dev>
References: <381875@nixpkgs.nixlore.dev> <381875.rc1964492899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381875#discussion_r1966622266
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -1,40 +1,29 @@
> [...]
>    buildPythonPackage,
> -  colormath,
> +  colormath2,
>    fetchFromGitHub,
> -  fetchpatch2,
>    lib,
>    pytestCheckHook,
>    setuptools,

Corrected and pushed, thanks !
