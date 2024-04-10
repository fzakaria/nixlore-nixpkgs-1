From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Wed, 10 Apr 2024 18:28:59 +0000
Message-ID: <298443.rc1559897075@nixpkgs.nixlore.dev>
In-Reply-To: <298443.rc1550996330@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.rc1550996330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1559897075
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belle-sip/default.nix b/pkgs/development/libraries/belle-sip/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ libantlr3c mbedtls_2 bctoolbox belr ];
>  
>    meta = with lib; {
> -    homepage = "https://linphone.org/technical-corner/belle-sip";
> +    homepage = "https://gitlab.linphone.org/BC/public/belle-sip";

They renewed certificate
