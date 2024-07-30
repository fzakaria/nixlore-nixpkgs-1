From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aerosandbox: init at 4.2.5; python312Packages.neurafoil: init at 0.2.3
Date: Tue, 30 Jul 2024 15:36:06 +0000
Message-ID: <326696.rc1697180021@nixpkgs.nixlore.dev>
In-Reply-To: <326696.rc1696993748@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev> <326696.rc1696993748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696#discussion_r1697180021
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casadi/default.nix b/pkgs/development/python-modules/casadi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  patchelf
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "casadi";
> +  version = "3.6.5";
> +  format = "wheel";

I'm working on it: https://github.com/nim65s/nixpkgs/tree/casadi
