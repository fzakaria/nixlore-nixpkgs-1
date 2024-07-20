From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sat, 20 Jul 2024 14:24:50 +0000
Message-ID: <313420.rc1685453163@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1623455757@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1623455757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1685453163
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

Oof :facepalm: 

> Formatting individual packages just creates chores, please just drop that commit.

@SuperSandro2000 you do realize that it's super-painful to review code like this?!
