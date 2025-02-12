From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 14:23:43 +0000
Message-ID: <381453.rc1952755580@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952733081@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952733081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952755580
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -39,24 +39,39 @@ buildPythonPackage rec {
>      scipy

yeah and IIUC they are propagated to the runtime environment. because the package needs them to run
