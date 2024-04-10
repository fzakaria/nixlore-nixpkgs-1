From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Wed, 10 Apr 2024 15:58:45 +0000
Message-ID: <294103.rc1559712907@nixpkgs.nixlore.dev>
In-Reply-To: <294103.rc1559285780@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.rc1559285780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1559712907
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "playit";

All other places where it's packaged it's called playit
