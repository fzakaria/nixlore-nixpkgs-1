From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 15 May 2024 13:13:24 +0000
Message-ID: <309064.rc1601623998@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1601623998
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,43 @@
> [...]
> -, qtbase
> -, qtsvg
> -, qttools
> -, qtwayland
> -, substituteAll
> -, vulkan-loader
> -, wayland
> -, wrapQtAppsHook

Personally, I think this is not a required change, and it enlarges the diff for a weak reason, but it is your right to format the expression how you wish, since you are a maintainer.
