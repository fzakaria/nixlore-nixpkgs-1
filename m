From: "MridulS" <MridulS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.scipp: init at 25.05.1
Date: Mon, 02 Jun 2025 11:35:01 +0000
Message-ID: <410117.rc2120876785@nixpkgs.nixlore.dev>
In-Reply-To: <410117.patch.acf24778de9d@nixpkgs.nixlore.dev>
References: <410117@nixpkgs.nixlore.dev> <410117.patch.acf24778de9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410117#discussion_r2120876785
X-GitHub-Login: MridulS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  # tests data
> +  symlinkJoin,
> +  fetchurl,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "plopp";
> +  version = "25.05.0";

https://github.com/scipp/plopp/releases/tag/25.06.0 should fix the failures for py313
