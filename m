From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 21:30:55 +0000
Message-ID: <391569.rc2006482874@nixpkgs.nixlore.dev>
In-Reply-To: <391569.patch.f8a7c481392a@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev> <391569.patch.f8a7c481392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#discussion_r2006482874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -99,6 +99,7 @@ rec {
>        mariadb
>        nginx
>        nodejs
> +      xz-after-bootstrap

Naturally, I wouldn't define this package globally, but only here via `callPackage`.
