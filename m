From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: install desktop and icon file
Date: Fri, 06 Jun 2025 01:24:00 +0000
Message-ID: <409262.rc2131259721@nixpkgs.nixlore.dev>
In-Reply-To: <409262.rc2127844797@nixpkgs.nixlore.dev>
References: <409262@nixpkgs.nixlore.dev> <409262.rc2127844797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409262#discussion_r2131259721
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -45,11 +46,22 @@ rustPlatform.buildRustPackage rec {
>      libadwaita
>      libX11
>      libXtst
> +    librsvg

`nix-build -A lan-mouse` in nixpkgs root
