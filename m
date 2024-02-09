From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.py-aosmith: 1.0.6 -> 1.0.8
Date: Fri, 09 Feb 2024 16:45:47 +0000
Message-ID: <287424.rc1484567273@nixpkgs.nixlore.dev>
In-Reply-To: <287424.rc1484103117@nixpkgs.nixlore.dev>
References: <287424@nixpkgs.nixlore.dev> <287424.rc1484103117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287424#discussion_r1484567273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-aosmith/default.nix b/pkgs/development/python-modules/py-aosmith/default.nix
> @@ -36,6 +38,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Python client library for A. O. Smith water heaters";
>      homepage = "https://github.com/bdr99/py-aosmith";
> +    changelog = "https://github.com/bdr99/py-aosmith/releases/tag/${version}";

But it's not helpful so it shouldn't be put in the commit message.
