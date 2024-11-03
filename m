From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Sun, 03 Nov 2024 12:47:27 +0000
Message-ID: <347640.rc1826974876@nixpkgs.nixlore.dev>
In-Reply-To: <347640@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1826974876
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-sim/default.nix b/pkgs/development/python-modules/git-sim/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  opencv4,
> +  typer,
> +  pydantic,
> +  fonttools,
> +  git-dummy,
> +}:
> +
> +buildPythonPackage rec {

I think this package is an application but not a library.
Could you move it to `by-name/gi/git-sim` from `python-modules/git-sim`?
Also, please use `buildPythonApplication` instead.
