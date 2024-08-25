From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: patch to work properly on apple silicon
Date: Sun, 25 Aug 2024 09:56:43 +0000
Message-ID: <337203.rc1730298578@nixpkgs.nixlore.dev>
In-Reply-To: <337203.patch.51bc064805e8@nixpkgs.nixlore.dev>
References: <337203@nixpkgs.nixlore.dev> <337203.patch.51bc064805e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337203#discussion_r1730298578
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-deu8zvgseDg2gQEnZiCda4TrbA6pleE9iItoZlsoMtE=";
>    };
>  
> +  patches = [ ./asahi-fix.patch ];

Add a comment on why the patch is necessary, also link the upstream PR/commit.

Amend your commit and force push.
