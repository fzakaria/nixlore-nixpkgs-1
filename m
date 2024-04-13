From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nptyping: Fix test bug
Date: Sat, 13 Apr 2024 10:31:07 +0000
Message-ID: <303716.rc1563939980@nixpkgs.nixlore.dev>
In-Reply-To: <303716.patch.8769a864d4c3@nixpkgs.nixlore.dev>
References: <303716@nixpkgs.nixlore.dev> <303716.patch.8769a864d4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303716#discussion_r1563939980
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
> @@ -51,6 +51,8 @@ buildPythonPackage rec {
>      "tests/test_typeguard.py"
>      # tries to build wheel of package, broken/unnecessary under Nix:
>      "tests/test_wheel.py"
> +    # Fails for some reason

"some reason" is not very good, is there an error message we can put ?
