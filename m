From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bork: init at 7.0.0
Date: Wed, 08 Nov 2023 14:20:25 +0000
Message-ID: <264473.rc1386697089@nixpkgs.nixlore.dev>
In-Reply-To: <264473.patch.39c5c4e3d2a6@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev> <264473.patch.39c5c4e3d2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473#discussion_r1386697089
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +, build
> +, coloredlogs
> +, packaging
> +, toml
> +, twine
> +, wheel
> +, ... }:

this is not necesarry in nixpkgs i believe
