From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 10:46:24 +0000
Message-ID: <409766.rc2154286454@nixpkgs.nixlore.dev>
In-Reply-To: <409766.rc2150046026@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.rc2150046026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2154286454
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,123 +1,122 @@
> [...]
>    # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
>    buildArgs ? "",
>    # what path to open a browser at
>    open ? "/index.html",
>  }:
>  let
> -  inherit (nodejs_latest.pkgs) live-server;
> +  error-page = writeShellApplication {

Yeah sort of. It'll still show fine.Or you append the closing tags afterwards. Probably doesn't matter.
