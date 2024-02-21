From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.plotnine: 0.12.4 -> 0.13.0, python311Packages.mizani: 0.9.3 -> 0.11.0
Date: Wed, 21 Feb 2024 00:00:48 +0000
Message-ID: <266042.rc1496698206@nixpkgs.nixlore.dev>
In-Reply-To: <266042.patch.62005d1d74c5@nixpkgs.nixlore.dev>
References: <266042@nixpkgs.nixlore.dev> <266042.patch.62005d1d74c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266042#discussion_r1496698206
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
> @@ -64,19 +64,24 @@ buildPythonPackage rec {
>      # Assertion Errors:
>      # Generated plot images do not exactly match the expected files.
>      # After manually checking, this is caused by extremely subtle differences in label placement.
> +    "tests/test_aes.py"

"Golden" tests comparing pixel values is daring 💪🏻
