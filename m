From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Fri, 08 Dec 2023 11:45:14 +0000
Message-ID: <271597.rc1420326748@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415392938@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1420326748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1471,9 +1471,11 @@ with python311Packages;
>  buildPythonPackage rec {
>    name = "mypackage";
>    src = ./path/to/package/source;
> -  propagatedBuildInputs = [
> +  dependencies = [

maybe buildSystemDependencies? Maybe someone else has a smart idea for something more nix-y.
