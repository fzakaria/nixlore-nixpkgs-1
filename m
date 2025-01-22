From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 19:48:34 +0000
Message-ID: <265771.rc1925877762@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1925837291@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1925837291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1925877762
X-GitHub-Login: nyabinary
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

I mean does this need to be changed :P I, personally, prefer it to be noted here.
