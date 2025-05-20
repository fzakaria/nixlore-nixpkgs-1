From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.156 -> 2.173
Date: Tue, 20 May 2025 15:26:36 +0000
Message-ID: <402566.rc2098272708@nixpkgs.nixlore.dev>
In-Reply-To: <402566.patch.c1dd1e0ef2a8@nixpkgs.nixlore.dev>
References: <402566@nixpkgs.nixlore.dev> <402566.patch.c1dd1e0ef2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402566#discussion_r2098272708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
> @@ -115,6 +125,6 @@ stdenv.mkDerivation rec {
>        toasteruwu
>      ];
>      mainProgram = "ed-odyssey-materials-helper";
> -    platforms = lib.platforms.linux;
> +    platforms = [ "x86_64-linux" ];

Have you checked whether an update script like https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ke/keyboard-layout-editor/package.nix#L37-L44 would work?
