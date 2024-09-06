From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchmate: 0.4.5 -> 0.5.2-unstable-2024-08-13
Date: Fri, 06 Sep 2024 17:00:40 +0000
Message-ID: <340066.rc1747449992@nixpkgs.nixlore.dev>
In-Reply-To: <340066.patch.09882242d16e@nixpkgs.nixlore.dev>
References: <340066@nixpkgs.nixlore.dev> <340066.patch.09882242d16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340066#discussion_r1747449992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watchmate/default.nix b/pkgs/applications/misc/watchmate/default.nix
> @@ -10,22 +10,24 @@
>  , wrapGAppsHook4
>  , glib
>  }:
> -
> +let appid = "io.gitlab.azymohliad.WatchMate";

This doesn't seem likely to change, so why not leave it inlined?
