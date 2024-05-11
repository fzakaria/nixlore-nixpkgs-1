From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: fix build on darwin, add mainProgram
Date: Sat, 11 May 2024 21:32:12 +0000
Message-ID: <310923.rc1597510428@nixpkgs.nixlore.dev>
In-Reply-To: <310923.patch.c4b50d203e9d@nixpkgs.nixlore.dev>
References: <310923@nixpkgs.nixlore.dev> <310923.patch.c4b50d203e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310923#discussion_r1597510428
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -141,6 +141,7 @@ let
>        homepage = "https://pidgin.im/";
>        license = lib.licenses.gpl2Plus;
>        platforms = lib.platforms.unix;
> +      broken = stdenv.isDarwin;

where is mainProgram?
