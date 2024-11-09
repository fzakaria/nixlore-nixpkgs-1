From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 14:36:40 +0000
Message-ID: <354534.rc1835414313@nixpkgs.nixlore.dev>
In-Reply-To: <354534.rc1835363399@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.rc1835363399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835414313
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
> @@ -41,15 +65,17 @@ stdenv.mkDerivation rec {
> [...]
>        -pa $out/lib/wings-${version}/ebin -run wings_start start_halt "$@"
>      EOF
> +
>      chmod +x $out/bin/wings
> +    runHook postInstall
>    '';
>  
>    meta = {

What makes you think otherwise? It trips static analysis, my LSP and possibly any maintainer.
