From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: fix deprecation warning and add darwin compatibility
Date: Mon, 20 Nov 2023 12:30:43 +0000
Message-ID: <268420.rc1399136268@nixpkgs.nixlore.dev>
In-Reply-To: <268420.rc1398812146@nixpkgs.nixlore.dev>
References: <268420@nixpkgs.nixlore.dev> <268420.rc1398812146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268420#discussion_r1399136268
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -47,6 +45,6 @@ stdenv.mkDerivation rec {
>      description = "A software that lets you send anything you want directly to a pastebin from the command line";
>      maintainers = with maintainers; [ raboof ];
>      license = licenses.gpl2;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ lib.platforms.darwin;

It runs on my Mac without any deprecation warnings :)
