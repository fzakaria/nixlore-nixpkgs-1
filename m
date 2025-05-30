From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlstarlet: fix build
Date: Fri, 30 May 2025 17:28:04 +0000
Message-ID: <412407.rc2116307305@nixpkgs.nixlore.dev>
In-Reply-To: <412407.rc2116270890@nixpkgs.nixlore.dev>
References: <412407@nixpkgs.nixlore.dev> <412407.rc2116270890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412407#discussion_r2116307305
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
> @@ -33,6 +33,11 @@ stdenv.mkDerivation rec {
>        url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
>        hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
>      })
> +    (fetchurl {

for the record, i won't block on this. Your change set works, and isn't blatantly wrong. I'd just like to understand why it is the way it is - especially now that the doc you referred to doesn't say what you thought it said.
