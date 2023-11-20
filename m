From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: fix deprecation warning and add darwin compatibility
Date: Mon, 20 Nov 2023 08:36:20 +0000
Message-ID: <268420.rc1398812146@nixpkgs.nixlore.dev>
In-Reply-To: <268420.patch.3f18b3cf10ae@nixpkgs.nixlore.dev>
References: <268420@nixpkgs.nixlore.dev> <268420.patch.3f18b3cf10ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268420#discussion_r1398812146
X-GitHub-Login: raboof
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

(I can't confirm darwin compatibility but will take your word for it ;) )
