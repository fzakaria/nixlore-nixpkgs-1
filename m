From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.16 -> 0.16.1
Date: Tue, 13 May 2025 14:12:58 +0000
Message-ID: <406394.rc2086935352@nixpkgs.nixlore.dev>
In-Reply-To: <406394.rc2086918305@nixpkgs.nixlore.dev>
References: <406394@nixpkgs.nixlore.dev> <406394.rc2086918305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406394#discussion_r2086935352
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
> @@ -29,7 +34,10 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    nativeBuildInputs = [ curl ];
> -  buildInputs = [ curl ];
> +  buildInputs = [
> +    curl
> +    perl

Also please add `strictDeps = true;`
