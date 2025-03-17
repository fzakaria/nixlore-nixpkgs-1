From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Mon, 17 Mar 2025 19:16:55 +0000
Message-ID: <390400.rc1999460246@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1999460246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2429,12 +2429,52 @@ with pkgs;
>  
>    maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
>  
> -  maple-mono = (callPackage ../data/fonts/maple-font { }).Mono;
> +  maple-mono-truetype = (callPackage ../data/fonts/maple-font { }).truetype;

We should programmatically generate those and put them into one file and not have 20+ inherits here.
