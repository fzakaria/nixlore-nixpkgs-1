From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keymapp: 1.3.6 -> 1.3.7; add darwin platform
Date: Wed, 14 May 2025 13:34:58 +0000
Message-ID: <402237.rc2088966984@nixpkgs.nixlore.dev>
In-Reply-To: <402237.rc2088734505@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev> <402237.rc2088734505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237#discussion_r2088966984
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
> @@ -2,73 +2,74 @@
> [...]
>      maintainers = with lib.maintainers; [
> +      afh
>        jankaifer
>        shawn8901
>      ];
> -    platforms = platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
>      license = lib.licenses.unfree;

ℹ️ Both Linux and Darwin are distributed as binaries (see [Details for Linux Installation](https://github.com/zsa/wally/wiki/Linux-install#3-download-the-latest-binary-and-run-it)) and I've changed this PR to include the correct `sourceProvenance`.
