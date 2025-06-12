From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Thu, 12 Jun 2025 13:27:25 +0000
Message-ID: <414318.rc2142740403@nixpkgs.nixlore.dev>
In-Reply-To: <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2142740403
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +let
> +  xercesc_3_2 = stdenv.mkDerivation rec {
> +    pname = "xerces-c";
> +    version = "3.2.3";
> +
> +    src = fetchurl {
> +      url = "mirror://apache/xerces/c/3/sources/${pname}-${version}.tar.gz";

I can change it, but I don't see the problem in doing this way. The [official xercesc package](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/xe/xercesc/package.nix#L34) does it this way...
