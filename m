From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: init at 2023.12.0
Date: Sun, 07 Jan 2024 12:35:16 +0000
Message-ID: <279341.rc1443997392@nixpkgs.nixlore.dev>
In-Reply-To: <279341.patch.7f0d206fcece@nixpkgs.nixlore.dev>
References: <279341@nixpkgs.nixlore.dev> <279341.patch.7f0d206fcece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279341#discussion_r1443997392
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +, libadwaita
> +, pkg-config
> +, wrapGAppsHook4
> +, glib
> +, shared-mime-info
> +, gdk-pixbuf
> +, blueprint-compiler
> +, python311

Why so specific?
