From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammastep: add missing wayland-scanner dependency
Date: Sun, 01 Sep 2024 04:31:46 +0000
Message-ID: <338688.rc1739971485@nixpkgs.nixlore.dev>
In-Reply-To: <338688.patch.61efff1e8244@nixpkgs.nixlore.dev>
References: <338688@nixpkgs.nixlore.dev> <338688.patch.61efff1e8244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338688#discussion_r1739971485
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -37,6 +39,7 @@ let
>          wrapPython
>          gobject-introspection
>          python
> +        wayland-scanner

`lib.optionals (pname == "gammastep") [ ... ]`
