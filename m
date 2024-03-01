From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add option to disable configuring a local postgresql db
Date: Fri, 01 Mar 2024 10:57:41 +0000
Message-ID: <289009.rc1508829744@nixpkgs.nixlore.dev>
In-Reply-To: <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
References: <289009@nixpkgs.nixlore.dev> <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289009#discussion_r1508829744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
> @@ -15,6 +15,10 @@ let
>              ADMIN_USERNAME=${username}
>              ADMIN_PASSWORD=${password}
>            '';

Whats the formatting on those writeText?! I first thought your intendation is way off 😂
