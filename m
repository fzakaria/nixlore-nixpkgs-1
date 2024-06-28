From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Fri, 28 Jun 2024 02:39:42 +0000
Message-ID: <320189.rc1658062027@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656624929@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656624929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1658062027
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:
> +
> +let
> +  reprint = buildPythonApplication rec {
> +    pname = "reprint";
> +    version = "0.6.0";
> +    src = fetchurl {

I've had trouble using `fetchPypi` It's what I used earlier but lots of 404 despite following the recommendations in the documentation. Also, DMT_core is the package name as formatted in PyPi. dmt-core will fail.
