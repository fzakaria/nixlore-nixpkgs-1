From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 22:21:18 +0000
Message-ID: <416213.rc2143750460@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143632110@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143632110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143750460
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
> @@ -90,7 +90,7 @@ buildPythonPackage rec {
>    # takes 30-180 mins to run entire test suite, not worth the CPU resources, slows down reviews
>    # with pytest-xdist, it still takes around 10 mins with 32 cores
>    # just run the csv tests, as this should give some indictation of correctness
> -  pytestFlagsArray = [
> +  pytestFlags = [
>      # datasette/app.py:14: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
>      "-W"
>      "ignore::DeprecationWarning"

Yep. Thank you for picking it out.
