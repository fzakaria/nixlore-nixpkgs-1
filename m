From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gstools: init at 1.5.2; python312Packages.hankel: init at 1.2.2; python312Packages.pyevtk: init at 1.2.0
Date: Fri, 26 Jul 2024 18:15:05 +0000
Message-ID: <325617.rc1693440424@nixpkgs.nixlore.dev>
In-Reply-To: <325617.patch.b7aa7ea4466f@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev> <325617.patch.b7aa7ea4466f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617#discussion_r1693440424
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gstools/default.nix b/pkgs/development/python-modules/gstools/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pyevtk,
> +  scipy,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gstools";
> +  version = "1.5.2";

version `1.6.0` is out since last week and there seems to be a hash mismatch now with the tag of version `1.5.2`
