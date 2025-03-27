From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Thu, 27 Mar 2025 15:48:16 +0000
Message-ID: <315400.rc2016988263@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r2016988263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = [
> +    attrs
> +  ];
> +
> +  pythonImportsCheck = [ "attrs_strict" ];
> +
> +  # No tests in the pypi archive
> +  doCheck = false;

The upstream repo has tags, so fetch that instead.
