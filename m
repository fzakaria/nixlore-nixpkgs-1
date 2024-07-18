From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 18 Jul 2024 07:45:49 +0000
Message-ID: <320189.rc1682367758@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.132205e87903@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.132205e87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1682367758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPythonPackage,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "verilogae";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

Please use fetchPypi and see other examples in the repo how to properly fetch the wheel.

Also why do we don't build from source?
