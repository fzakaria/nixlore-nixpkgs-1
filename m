From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: add desktop icon
Date: Fri, 26 Jan 2024 22:13:24 +0000
Message-ID: <284080.rc1468195224@nixpkgs.nixlore.dev>
In-Reply-To: <284080.rc1468188458@nixpkgs.nixlore.dev>
References: <284080@nixpkgs.nixlore.dev> <284080.rc1468188458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284080#discussion_r1468195224
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
> @@ -144,11 +145,26 @@ in stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "Rogue-like game";
>      homepage = "http://nethack.org/";
>      license = "nethack";
>      platforms = if x11Mode then platforms.linux else platforms.unix;
>      maintainers = with maintainers; [ abbradar ];
> +    mainProgram = "nethack";

closing this thread. see no task here.
