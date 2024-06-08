From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexxy: init at 0-unstable-2024-02-24
Date: Sat, 08 Jun 2024 06:23:42 +0000
Message-ID: <318012.rc1631897640@nixpkgs.nixlore.dev>
In-Reply-To: <318012.rc1631892440@nixpkgs.nixlore.dev>
References: <318012@nixpkgs.nixlore.dev> <318012.rc1631892440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318012#discussion_r1631897640
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexxy/package.nix b/pkgs/by-name/he/hexxy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  gitUpdater,
> +}: let
> +  pname = "hexxy";
> +  version = "unstable-2024-06-07";
> +in

You're right, I've previously did something that'd require either `rec` or this `let in` block. Changing shortly.
