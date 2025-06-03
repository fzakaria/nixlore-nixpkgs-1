From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Tue, 03 Jun 2025 17:19:21 +0000
Message-ID: <413658.rc2124472653@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2124472653
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
> @@ -80,13 +80,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    };
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Distributed Stockfish analysis for lichess.org";
>      homepage = "https://github.com/lichess-org/fishnet";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [

I think this is not a bad use-case of `with`.
