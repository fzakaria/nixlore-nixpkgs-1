From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Sat, 22 Mar 2025 13:55:34 +0000
Message-ID: <390412.rc2008776996@nixpkgs.nixlore.dev>
In-Reply-To: <390412.rc2001567010@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev> <390412.rc2001567010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#discussion_r2008776996
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
>        substituteInPlace Makefile.osx --replace "x86_64" "arm64"
>      '';
>  
> +  NIX_LDFLAGS = "-headerpad_max_install_names";

Rebased and removed.
