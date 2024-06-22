From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 17:33:00 +0000
Message-ID: <321785.rc1649750701@nixpkgs.nixlore.dev>
In-Reply-To: <321785.patch.859183c05892@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.patch.859183c05892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649750701
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -673,6 +673,7 @@ mapAliases ({
>    libcxxabi = throw "'libcxxabi' was merged into 'libcxx'"; # Converted to throw 2024-03-08
>    libdwarf_20210528 = throw "'libdwarf_20210528' has been removed because it is not used in nixpkgs, move to libdwarf"; # Added 2024-03-23
>    libgme = game-music-emu; # Added 2022-07-20
> +  libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22

Maybe this should be part of the previous commit.
