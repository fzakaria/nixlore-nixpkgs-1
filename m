From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Tue, 05 Dec 2023 11:18:09 +0000
Message-ID: <271597.rc1415391179@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1415391179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -299,12 +299,12 @@ python3Packages.buildPythonApplication rec {
>      hash  = "sha256-Pe229rT0aHwA98s+nTHQMEFKZPo/yw6sot8MivFDvAw=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [

The name of this hints that it would be a string despite it being a list which can contain more than one thing. Also it is not camelCased.
