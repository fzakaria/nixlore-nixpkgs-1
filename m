From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Mon, 23 Dec 2024 21:22:36 +0000
Message-ID: <360236.rc1896131177@nixpkgs.nixlore.dev>
In-Reply-To: <360236.rc1881744636@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.rc1881744636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1896131177
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  gd,
> +  glib,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "st-snazzy";
> +  version = "0.8.5";

asked on Matrix and people suggested `version = "0.8.5-unstable-2024-09-06";`, so I made the change.
