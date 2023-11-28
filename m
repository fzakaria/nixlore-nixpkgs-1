From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibutils: fix cross compilation
Date: Tue, 28 Nov 2023 09:53:17 +0000
Message-ID: <270556.rc1407498227@nixpkgs.nixlore.dev>
In-Reply-To: <270556.patch.54466394caed@nixpkgs.nixlore.dev>
References: <270556@nixpkgs.nixlore.dev> <270556.patch.54466394caed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270556#discussion_r1407498227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bibutils/default.nix b/pkgs/tools/misc/bibutils/default.nix
> @@ -18,13 +18,20 @@ stdenv.mkDerivation rec {
>        --replace '-Wl,-soname,$(SONAME)' ""
>    '';
>  
> +  configurePlatforms = [ ];

What is the default value of this and why is it causing issues?
