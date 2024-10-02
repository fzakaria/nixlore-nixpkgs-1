From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Wed, 02 Oct 2024 20:58:16 +0000
Message-ID: <345996.rc1785243095@nixpkgs.nixlore.dev>
In-Reply-To: <345996.r2344095257@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.r2344095257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785243095
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> +{ pkgs }:
> +let
> +  vgpkgs = import (pkgs.fetchFromGitHub {

Do not do this. If you have problems with the dependencies, please share that instead of trying to use a different revision
