From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igir: remove TheBrainScrambler as maintainer
Date: Tue, 30 Jul 2024 20:17:12 +0000
Message-ID: <331049.rc1697529335@nixpkgs.nixlore.dev>
In-Reply-To: <331049.rc1696764634@nixpkgs.nixlore.dev>
References: <331049@nixpkgs.nixlore.dev> <331049.rc1696764634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331049#discussion_r1697529335
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -39,7 +39,7 @@ buildNpmPackage rec {
>      mainProgram = "igir";
>      homepage = "https://igir.io";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ TheBrainScrambler ];
> +    maintainers = with maintainers; [ ];

Let's not be too pedantic in a PR like this.

Also, this overly strict check is subject to removal anyways.
