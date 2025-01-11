From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Sat, 11 Jan 2025 13:44:04 +0000
Message-ID: <364135.rc1912053233@nixpkgs.nixlore.dev>
In-Reply-To: <364135.rc1912050930@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.rc1912050930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1912053233
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,7 +355,6 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> -      whisparr = 328;

Oops, looks like I bungled that when migrating to `DynamicUser` 👀 
Thanks for noticing, should be fixed now.
