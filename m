From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinxemoji: Fix missing propagated dependency on "setuptools"
Date: Wed, 24 Jan 2024 13:58:55 +0000
Message-ID: <282672.rc1464955090@nixpkgs.nixlore.dev>
In-Reply-To: <282672.rc1464902479@nixpkgs.nixlore.dev>
References: <282672@nixpkgs.nixlore.dev> <282672.rc1464902479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282672#discussion_r1464955090
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-version-warning/default.nix b/pkgs/development/python-modules/sphinx-version-warning/default.nix
> @@ -18,7 +18,7 @@
>  buildPythonPackage {
>    pname = "sphinx-version-warning";
>    version = "unstable-2019-08-10";
> -  format = "pyproject";
> +  format = "setuptools";

Yes, that will also work.
