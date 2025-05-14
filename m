From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/application/graphics: use callPackage
Date: Wed, 14 May 2025 18:39:55 +0000
Message-ID: <406042.rc2089527398@nixpkgs.nixlore.dev>
In-Reply-To: <406042.rc2089509735@nixpkgs.nixlore.dev>
References: <406042@nixpkgs.nixlore.dev> <406042.rc2089509735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406042#discussion_r2089527398
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -48,10 +46,11 @@ mkDerivation rec {
>    };
>  
>    buildInputs = [
> +    libsForQt5.wrapQtAppsHook

oops I meant to put this in nativeBuildInputs
