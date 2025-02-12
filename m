From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:29:47 +0000
Message-ID: <381453.rc1952886665@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952867047@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952867047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952886665
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +
> +  # tests
> +  pylibjpeg-libjpeg,
> +  pylibjpeg,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {

I dont understand why would we do that tho? it is more unreadable that way. also the `rec` keyword is in almost every package. And all the exceptions i see to this have relatively more complex logic in them that justifies that.

If you dont mind, i am against this change.
