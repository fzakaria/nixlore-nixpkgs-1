From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 12:20:07 +0000
Message-ID: <330473.rc1695115921@nixpkgs.nixlore.dev>
In-Reply-To: <330473.rc1694708588@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.rc1694708588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1695115921
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  pixman,
> +  pkg-config,
> +  stdenv,
> +  testers,
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  wlroots,

Okay, I haven't noticed you haven't removed the callPackage call, I thought you did.
