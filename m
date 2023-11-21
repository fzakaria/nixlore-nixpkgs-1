From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Tue, 21 Nov 2023 06:26:09 +0000
Message-ID: <268633.rc1400079832@nixpkgs.nixlore.dev>
In-Reply-To: <268633.rc1400017175@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.rc1400017175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1400079832
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, buildPythonPackage, fetchPypi, numpy, matplotlib, nose }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, matplotlib
> +, numpy
> +, pytestCheckHook
> +, python3

Ah, how embarrassing.
