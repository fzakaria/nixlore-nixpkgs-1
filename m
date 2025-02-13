From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Thu, 13 Feb 2025 22:41:13 +0000
Message-ID: <381453.rc1955311659@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1953714800@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1953714800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1955311659
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +  # build-system
> +  setuptools,
> +
> +  # dependencies
>    gdcm,
>    nibabel,
>    numpy,
> +  pillow,

In its absence the tests fail. I should have included it in the nativeCheckInputs. fixing it
