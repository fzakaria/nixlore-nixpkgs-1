From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 01:13:01 +0000
Message-ID: <308157.rc1594853441@nixpkgs.nixlore.dev>
In-Reply-To: <308157.rc1594795328@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.rc1594795328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1594853441
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -82,6 +82,7 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      "tests/test_proxy_connect.py"
>      "tests/test_utils_display.py"
> +    #"tests/test_utils_python.py"

This was a leftover comment that's not needed anymore, will be removed.
