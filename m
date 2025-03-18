From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Tue, 18 Mar 2025 17:19:09 +0000
Message-ID: <390412.rc2001567010@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#discussion_r2001567010
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
>        substituteInPlace Makefile.osx --replace "x86_64" "arm64"
>      '';
>  
> +  NIX_LDFLAGS = "-headerpad_max_install_names";

What does this do? Add comment maybe?
