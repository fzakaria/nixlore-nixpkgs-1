From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors: init at 2021-09-18
Date: Thu, 07 Dec 2023 20:01:55 +0000
Message-ID: <266094.rc1419544554@nixpkgs.nixlore.dev>
In-Reply-To: <266094.rc1418119011@nixpkgs.nixlore.dev>
References: <266094@nixpkgs.nixlore.dev> <266094.rc1418119011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266094#discussion_r1419544554
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, xcursorgen
> +}:
> +let
> +  py = python3.withPackages (ps: with ps; [ cairosvg ]);
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "vimix-cursors";
> +  version = "unstable-2021-09-18";

Just learned that our packaging guidelines were updated. I was still on the "use `unstable-<data>`" model.
