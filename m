From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime3ds: fix build with newer boost
Date: Wed, 08 Jan 2025 17:19:47 +0000
Message-ID: <371590.rc1907535586@nixpkgs.nixlore.dev>
In-Reply-To: <371590.patch.6ff1354793be@nixpkgs.nixlore.dev>
References: <371590@nixpkgs.nixlore.dev> <371590.patch.6ff1354793be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371590#discussion_r1907535586
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
> @@ -112,6 +113,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ++ optional useDiscordRichPresence rapidjson;
>  
> +  patches = [
> +    # Fix boost errors
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/Tatsh/tatsh-overlay/fa2f92b888f8c0aab70414ca560b823ffb33b122/games-emulation/lime3ds/files/lime3ds-0002-boost-fix.patch";
> +      hash = "sha256-XJogqvQE7I5lVHtvQja0woVlO40blhFOqnoYftIQwJs=";
> +    })

please link to relevant PR if this is not already merged ustream
