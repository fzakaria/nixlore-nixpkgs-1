From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 14 Feb 2024 15:51:17 +0000
Message-ID: <286496.rc1489701276@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.b9ae6e4e9e14@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.b9ae6e4e9e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1489701276
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trogon/default.nix b/pkgs/development/python-modules/trogon/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, textual
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "trogon";
> +  version = "0.5.0";
> +  pyproject = true;
> +

The package should also indicate that it requires at least Python 3.7 (e.g. through `pythonOlder`).
