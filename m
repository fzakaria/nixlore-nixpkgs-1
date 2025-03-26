From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weylus: unstable-2022-06-07 -> 0.11.4-unstable-2025-02-24; modernize derivation; move to by-name
Date: Wed, 26 Mar 2025 07:47:11 +0000
Message-ID: <391603.rc2013555256@nixpkgs.nixlore.dev>
In-Reply-To: <391603.patch.8044e7113c84@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev> <391603.patch.8044e7113c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603#discussion_r2013555256
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,121 +1,114 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
>    typescript,
> -  ApplicationServices,
> -  Carbon,
> -  Cocoa,
> -  VideoToolbox,
> -  libxkbcommon,

I get all this is now alphabetically ordered, but lib, stdenv are usually at the top.
