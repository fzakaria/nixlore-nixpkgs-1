From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] GNOME: update extensions for v46
Date: Tue, 09 Apr 2024 17:10:49 +0000
Message-ID: <302860.rc1558035899@nixpkgs.nixlore.dev>
In-Reply-To: <302860.patch.26c3c7141e60@nixpkgs.nixlore.dev>
References: <302860@nixpkgs.nixlore.dev> <302860.patch.26c3c7141e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302860#discussion_r1558035899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
> @@ -1,14 +1,19 @@
> -{ fetchFromGitHub, lib, stdenv }:
> +{ fetchFromGitHub, lib, stdenv, unstableGitUpdater }:
> +
> +# There are no tagged releases anymore so we're using unstable
> +# but having this keep getting updated for every upstream commit
> +# seems pointless.

It doesn't update for every commit and has a delay of IIRC a week or so
