From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Mon, 19 Feb 2024 11:11:47 +0000
Message-ID: <287864.rc1494390350@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1494390350
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  tabulate,
> +  pytest,
> +  pytest-asyncio,
> +  youtube-dl
> +}:
> +buildPythonPackage rec {
> +  pname = "jishaku";
> +  version = "2.5.2";

Please add `pyproject = true;` here.
