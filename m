From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
Date: Fri, 17 May 2024 15:09:51 +0000
Message-ID: <312461.rc1605161658@nixpkgs.nixlore.dev>
In-Reply-To: <312461.patch.d479157bde14@nixpkgs.nixlore.dev>
References: <312461@nixpkgs.nixlore.dev> <312461.patch.d479157bde14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312461#discussion_r1605161658
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devgoldyutils/default.nix b/pkgs/development/python-modules/devgoldyutils/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools-scm
> +}:

`nix shell nixpkgs/master#nixfmt-rfc-style -c nixfmt pkgs/development/python-modules/devgoldyutils/default.nix`
