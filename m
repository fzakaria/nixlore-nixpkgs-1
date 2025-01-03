From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimpPlugins.bimp: fix gcc-14 build; gimpPlugins.gap: drop; gimpPlugins.gimplensfun: fix clang build
Date: Fri, 03 Jan 2025 01:15:40 +0000
Message-ID: <369822.rc1901404558@nixpkgs.nixlore.dev>
In-Reply-To: <369822.rc1900553481@nixpkgs.nixlore.dev>
References: <369822@nixpkgs.nixlore.dev> <369822.rc1900553481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369822#discussion_r1901404558
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -387,7 +326,6 @@ lib.makeScope pkgs.newScope (
>  
>          license = lib.licenses.gpl3Plus;
>          maintainers = [ ];
> -        platforms = lib.platforms.gnu ++ lib.platforms.linux;

That documentation has been out of date since 2016; see https://github.com/NixOS/nixpkgs/pull/19990 and https://github.com/NixOS/nixpkgs/pull/351919. (It should probably be updated. I didn’t know it said that until right now.)
