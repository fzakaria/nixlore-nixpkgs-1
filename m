From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:55:51 +0000
Message-ID: <336849.rc1771267070@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1771247466@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1771247466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771267070
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pid-fan-controller/package.nix b/pkgs/by-name/pi/pid-fan-controller/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +}:
> +let
> +  pver = "0.1.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "pid-fan-controller";
> +  version = pver;

No real reason. Some people prefer to just have `version` inside the `let...in` statement, and some people prefer to have everything, including `src` and `meta` in the `let...in`. Feel free to do whatever you think is best.
