From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Thu, 04 Apr 2024 06:24:30 +0000
Message-ID: <298443.rc1550996330@nixpkgs.nixlore.dev>
In-Reply-To: <298443.patch.368a3518a93d@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.patch.368a3518a93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1550996330
X-GitHub-Login: wolfgangwalther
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

Certificate expired here yesterday :/
