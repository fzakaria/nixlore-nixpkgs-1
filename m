From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Tue, 25 Jun 2024 01:17:36 +0000
Message-ID: <322087.rc1651835044@nixpkgs.nixlore.dev>
In-Reply-To: <322087.rc1650710726@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.rc1650710726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1651835044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ninja,
> +  pkg-config,
> +  wrapGAppsHook4,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "binary";
> +  version = "0.3";
> +  pyproject = false;

Nowadays we use `pyproject = false`.

Why did you suggest the opposite, @SuperSandro2000 ?
