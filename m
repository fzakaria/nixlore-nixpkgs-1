From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammastep: add missing wayland-scanner dependency
Date: Sun, 01 Sep 2024 11:26:38 +0000
Message-ID: <338688.rc1740080422@nixpkgs.nixlore.dev>
In-Reply-To: <338688.rc1739971485@nixpkgs.nixlore.dev>
References: <338688@nixpkgs.nixlore.dev> <338688.rc1739971485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338688#discussion_r1740080422
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -37,6 +39,7 @@ let
>          wrapPython
>          gobject-introspection
>          python
> +        wayland-scanner

Updated :+1:
