From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Sun, 07 Jul 2024 21:27:56 +0000
Message-ID: <321405.rc1667768030@nixpkgs.nixlore.dev>
In-Reply-To: <321405.rc1667758405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev> <321405.rc1667758405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#discussion_r1667768030
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/update.bash b/pkgs/by-name/ne/nexusmods-app/update.bash
> @@ -1,9 +1,10 @@
> [...]
> +#!nix-shell -I nixpkgs=./. -i bash -p nix-update nixfmt-rfc-style
>  #shellcheck shell=bash
>  
>  set -o errexit -o nounset -o pipefail
>  
>  package=nexusmods-app
>  nix-update "$package"
>  "$(nix-build --attr "$package".fetch-deps --no-out-link)"

Perhaps. I think it's used commonly throughout dotnet packages, IDK how widespread it is elsewhere.
