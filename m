From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempest: add missing pynacl checkInput to fix build
Date: Fri, 18 Oct 2024 15:49:39 +0000
Message-ID: <349523.rc1806711879@nixpkgs.nixlore.dev>
In-Reply-To: <349523.patch.284e618ce5b9@nixpkgs.nixlore.dev>
References: <349523@nixpkgs.nixlore.dev> <349523.patch.284e618ce5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349523#discussion_r1806711879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -74,6 +75,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      hacking
>      oslotest
> +    pynacl

This should probably come from paramiko.optional-dependencies
