From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 22 Aug 2024 13:43:16 +0000
Message-ID: <336002.rc1727088260@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.4403dedba8dc@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.4403dedba8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1727088260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "DMT.core"
> +    "reprint"
> +    "verilogae"
> +  ];
> +
> +  LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";

You are sure we cannot use patchelf here?
