From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 18:30:21 +0000
Message-ID: <351902.rc1827039259@nixpkgs.nixlore.dev>
In-Reply-To: <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827039259
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -52,6 +52,7 @@ in
>  buildPythonPackage rec {
>    pname = "openusd";
>    version = "24.08";
> +  pyproject = false;

This change (and format) are unrelated to this commit, please consider splitting out or elaborate.
