From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasmusic-toolbar: init at 1.2.1
Date: Sun, 30 Jun 2024 21:00:16 +0000
Message-ID: <319671.rc1660307845@nixpkgs.nixlore.dev>
In-Reply-To: <319671.patch.4ece7b95fc20@nixpkgs.nixlore.dev>
References: <319671@nixpkgs.nixlore.dev> <319671.patch.4ece7b95fc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319671#discussion_r1660307845
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasmusic-toolbar/package.nix b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/plasma/plasmoids/plasmusic-toolbar
> +    cp -r $src/src/* $out/share/plasma/plasmoids/plasmusic-toolbar
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Many people prefer nowadays using `with lib;` as less as possible.
