From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Sat, 03 Aug 2024 17:38:41 +0000
Message-ID: <331355.rc1702851952@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1702850401@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1702850401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1702851952
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -127,5 +130,29 @@ buildDotnetModule rec {
>        MattSturgeon
>      ];
>      platforms = lib.platforms.linux;
> +    description = "Game mod installer, creator and manager";
> +    longDescription = ''
> +      ${meta.description}.
> +

Are they _always_ rendered together? Would including the more verbose description from upstream be ok?
