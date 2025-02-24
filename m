From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Mon, 24 Feb 2025 08:21:11 +0000
Message-ID: <384329.rc1967186402@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1966913092@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1966913092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1967186402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitea,
> +  lib,
> +  pytestCheckHook,
> +  setuptools,
> +  setuptools-scm,

Yes, `lib` and `stdenv` should be the first two, and the rest should follow in the order of apparition.
Unfortunately, this is probably another example of "undocumented convention". I'm not sure it is properly stated anywhere...
