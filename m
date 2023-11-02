From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 08:09:41 +0000
Message-ID: <264419.rc1379726042@nixpkgs.nixlore.dev>
In-Reply-To: <264419.rc1379687229@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev> <264419.rc1379687229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#discussion_r1379726042
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond-cemuhook/default.nix b/pkgs/os-specific/linux/joycond-cemuhook/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub}:
> +
> +python3Packages.buildPythonPackage {

The differences are listed in the [docs](https://ryantm.github.io/nixpkgs/languages-frameworks/python/#buildpythonapplication-function). Generally `buildPythonPackage` is used when the project is supposed to be available as a python library.
