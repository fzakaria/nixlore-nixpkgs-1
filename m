From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: Fix broken build
Date: Thu, 19 Jun 2025 03:35:42 +0000
Message-ID: <418038.rc2156018501@nixpkgs.nixlore.dev>
In-Reply-To: <418038.patch.98702f22b120@nixpkgs.nixlore.dev>
References: <418038@nixpkgs.nixlore.dev> <418038.patch.98702f22b120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418038#discussion_r2156018501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -54,6 +54,9 @@ buildPythonPackage rec {
>      "passlib"
>      "typing-extensions" # https://github.com/NixOS/nixpkgs/pull/397082
>      "tornado"
> +    "cryptography"
> +    "flask"
> +    "pyopenssl"

These were previously sorted alphabetically.
