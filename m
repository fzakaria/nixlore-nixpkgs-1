From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.5.8 -> 0.6.0
Date: Sun, 03 Nov 2024 06:04:13 +0000
Message-ID: <343763.rc1826910777@nixpkgs.nixlore.dev>
In-Reply-To: <343763.rc1825892541@nixpkgs.nixlore.dev>
References: <343763@nixpkgs.nixlore.dev> <343763.rc1825892541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343763#discussion_r1826910777
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -43,6 +45,11 @@ rustPlatform.buildRustPackage rec {
>      glib
>      gtk3
>      pango
> +  ] ++ lib.optionals stdenv.isDarwin [

@FliegendeWurst Done :)
