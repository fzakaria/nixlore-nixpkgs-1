From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:52:22 +0000
Message-ID: <307880.rc1667288369@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667256937@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667288369
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ln -s '${targetPrefix}unwinddump' "$out/bin/${targetPrefix}dwarfdump"
> +    ln -s unwinddump.1 "$out/share/man/man1/dwarfdump.1"
> +    ln -s ld-classic.1 "$out/share/man/man1/ld.1"
> +    ln -s ld.1 "$out/share/man/man1/ld64.1"
> +    moveToOutput lib/libprunetrie.a "$dev"
> +  '';
> +
> +  __structuredAttrs = true;

I’ve been enabling it on all derivations I maintain.
