From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 02:08:08 +0000
Message-ID: <386257.rc1976524336@nixpkgs.nixlore.dev>
In-Reply-To: <386257.patch.12ccc770aacd@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev> <386257.patch.12ccc770aacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#discussion_r1976524336
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
>      ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
>  
>    nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
> -  buildInputs = [
> +  propagatedBuildInputs = [

good catch
