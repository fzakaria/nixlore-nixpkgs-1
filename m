From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 21:11:31 +0000
Message-ID: <382636.rc1957415728@nixpkgs.nixlore.dev>
In-Reply-To: <382636.patch.1f9f11a562e4@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.patch.1f9f11a562e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957415728
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pex";
> -  version = "2.29.0";
> +  version = "2.33.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

Can be removed; Python 3.7 is not in nixpkgs
