From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 20:37:57 +0000
Message-ID: <263010.rc1369240569@nixpkgs.nixlore.dev>
In-Reply-To: <263010.r1693481862@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.r1693481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1369240569
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/pyprland/default.nix b/pkgs/applications/window-managers/hyprwm/pyprland/default.nix
> @@ -0,0 +1,14 @@
> +{ lib
> +, poetry2nix
> +, fetchFromGitHub
> +}:
> +
> +
> +poetry2nix.mkPoetryApplication rec {
> +  projectDir = fetchFromGitHub (lib.importJSON ./src.json);

why `src.json`? should be inlined
