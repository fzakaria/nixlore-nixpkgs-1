From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sat, 20 Jul 2024 13:28:03 +0000
Message-ID: <313420.rc1685435147@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1623455757@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1623455757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1685435147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -134,19 +136,19 @@ stdenv.mkDerivation rec {
> [...]
>    postFixup =
>      ''
> -      # Fix program name in --help
> -      substituteInPlace $out/bin/pass \
> -        --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
> +        # Fix program name in --help
> +        substituteInPlace $out/bin/pass \
> +          --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"

If people have hard feelings, a bug report may be worth it.

That said, please split formatting changes into other commits. This makes reviewing code painfully annoying.
