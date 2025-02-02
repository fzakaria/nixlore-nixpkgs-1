From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 22:37:38 +0000
Message-ID: <378176.rc1938600177@nixpkgs.nixlore.dev>
In-Reply-To: <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1938600177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -9,8 +9,8 @@
>    fmt,
>    libidn,
>    pkg-config,
> -  spidermonkey_78,

thank god, we can now get rid of another python 3.9 user. Going to open a PR for that after merging this.
