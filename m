From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hyppo: unbreak
Date: Sun, 26 May 2024 04:18:36 +0000
Message-ID: <314647.rc1615018996@nixpkgs.nixlore.dev>
In-Reply-To: <314647.rc1614975715@nixpkgs.nixlore.dev>
References: <314647@nixpkgs.nixlore.dev> <314647.rc1614975715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314647#discussion_r1615018996
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyppo/default.nix b/pkgs/development/python-modules/hyppo/default.nix
> @@ -16,7 +16,7 @@
>  buildPythonPackage rec {
>    pname = "hyppo";
>    version = "0.4.0";
> -  format = "setuptools";
> +  pyproject = true;

Done!
