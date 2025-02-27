From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.guestfs: disable
Date: Thu, 27 Feb 2025 18:35:11 +0000
Message-ID: <385536.rc1974139373@nixpkgs.nixlore.dev>
In-Reply-To: <385536.rc1974121496@nixpkgs.nixlore.dev>
References: <385536@nixpkgs.nixlore.dev> <385536.rc1974121496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385536#discussion_r1974139373
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -11,6 +12,9 @@ buildPythonPackage rec {
>    version = "1.40.1";
>    format = "setuptools";
>  
> +  # undefined symbol: PyEval_CallObject

 `PyEval_CallObject` is the error when running on NixOS 24.11.20250225.5d7db46 but I do get `PyEval_ThreadsInitialized` when ruining on master.
