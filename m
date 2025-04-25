From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: fix version string
Date: Fri, 25 Apr 2025 09:18:26 +0000
Message-ID: <401443.rc2059876952@nixpkgs.nixlore.dev>
In-Reply-To: <401443.rc2058671375@nixpkgs.nixlore.dev>
References: <401443@nixpkgs.nixlore.dev> <401443.rc2058671375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401443#discussion_r2059876952
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
> @@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
>      [
>        "-s"
>        "-w"
> -      "-X github.com/werf/werf/v2/pkg/werf.Version=${finalAttrs.src.rev}"
> +      "-X github.com/werf/werf/v2/pkg/werf.Version=${finalAttrs.src.tag}"

Agreed.
