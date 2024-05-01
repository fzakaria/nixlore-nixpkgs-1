From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu: 5.0-21088 -> 5.0-21460
Date: Wed, 01 May 2024 09:53:44 +0000
Message-ID: <307975.rc1586104522@nixpkgs.nixlore.dev>
In-Reply-To: <307975.patch.d0f6f51cb8f0@nixpkgs.nixlore.dev>
References: <307975@nixpkgs.nixlore.dev> <307975.patch.d0f6f51cb8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307975#discussion_r1586104522
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -124,6 +117,8 @@ stdenv.mkDerivation rec {
>      sfml
>      xxHash
>      xz # LibLZMA
> +    # FIXME: Causes linker errors
> +    #zlib-ng

im guessing this is meant to be used over a submodule. might be good to specify that along with why it doesn't work. otherwise lgtm
