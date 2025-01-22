From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 20:30:28 +0000
Message-ID: <265771.rc1925923308@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1925837291@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1925837291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1925923308
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,182 @@
> [...]
> +  shelter = fetchurl {
> +    url = "https://raw.githubusercontent.com/uwu/shelter-builds/de7151650c240fc226d41ff898547edc4d23c94d/shelter.js";
> +    hash = "sha256-dqAbq4O61t91gnVBOiN5KgJG3Frg9ePMPKjn9QWtkws=";
> +    meta = {
> +      homepage = "https://github.com/uwu/shelter";
> +      sourceProvenance = [ lib.sourceTypes.binaryBytecode ]; # actually, minified JS
> +      license = lib.licenses.cc0;
> +    };

It doesn't, I was just pointing it out as the sourceProvenance for it is already declared in the main package's meta

Though, it probably would be a good idea to place the CC0 licenses there as well as it is being vendored
