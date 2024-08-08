From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Thu, 08 Aug 2024 17:46:29 +0000
Message-ID: <333086.rc1710002572@nixpkgs.nixlore.dev>
In-Reply-To: <333086.rc1708256741@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.rc1708256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1710002572
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +  python,

I guess you've meant adding the dependency packages so pythonPackages.callPackage args can override them, IDK
