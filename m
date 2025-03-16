From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: 2.1.0 -> 5.0.0
Date: Sun, 16 Mar 2025 14:34:03 +0000
Message-ID: <286390.rc1997632538@nixpkgs.nixlore.dev>
In-Reply-To: <286390.rc1477504519@nixpkgs.nixlore.dev>
References: <286390@nixpkgs.nixlore.dev> <286390.rc1477504519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286390#discussion_r1997632538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -1,41 +1,25 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace configure.ac --replace 0.19 0.20
> -  '';
> -
>    nativeBuildInputs = [ autoreconfHook pkg-config gettext ];
>    buildInputs = [ ncurses ];
>  
> -  configureFlags = lib.optional stdenv.hostPlatform.isMusl "--disable-nls";

Tested `pkgsMusl.nudoku`, builds fine
