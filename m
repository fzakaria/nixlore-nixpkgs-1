From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages: unbreak packages that no longer seem to be broken
Date: Tue, 13 May 2025 20:21:44 +0000
Message-ID: <406692.rc2087571025@nixpkgs.nixlore.dev>
In-Reply-To: <406692.patch.59ac94d35925@nixpkgs.nixlore.dev>
References: <406692@nixpkgs.nixlore.dev> <406692.patch.59ac94d35925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692#discussion_r2087571025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
> @@ -31,6 +31,7 @@ buildPythonPackage rec {
>      decorator
>      numpy
>      scipy
> +    setuptools

Are we sure this isn't a `build-system` dependency?
