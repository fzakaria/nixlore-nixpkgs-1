From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Mon, 11 Nov 2024 05:30:07 +0000
Message-ID: <350589.rc1835977463@nixpkgs.nixlore.dev>
In-Reply-To: <350589.rc1835895936@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev> <350589.rc1835895936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#discussion_r1835977463
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  gradle,
> +  makeWrapper,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +let
> +  pname = "recaf";
> +  version = "4.0.0-SNAPSHOT";

These tags are for an older, no longer supported, but technically stable version. There is a PR for Recaf 2.x that was created later and WIP - https://github.com/NixOS/nixpkgs/pull/354184. The current master branch is 4.x

How should we resolve this? Should I rename the package to `recaf4` or `recaf_4` so that the stable package (version 2) is called `recaf` or leave it as it is?
