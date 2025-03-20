From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 22:17:51 +0000
Message-ID: <391569.rc2006539287@nixpkgs.nixlore.dev>
In-Reply-To: <391569.rc2006482874@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev> <391569.rc2006482874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#discussion_r2006539287
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -99,6 +99,7 @@ rec {
>        mariadb
>        nginx
>        nodejs
> +      xz-after-bootstrap

makes complete sense yes.
