From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-monitor-attached: init at 0.1.5
Date: Fri, 26 Jan 2024 13:35:00 +0000
Message-ID: <283262.rc1467662106@nixpkgs.nixlore.dev>
In-Reply-To: <283262.rc1467318985@nixpkgs.nixlore.dev>
References: <283262@nixpkgs.nixlore.dev> <283262.rc1467318985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283262#discussion_r1467662106
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-monitor-attached/package.nix b/pkgs/by-name/hy/hyprland-monitor-attached/package.nix
> @@ -0,0 +1,24 @@
> +{ rustPlatform, fetchFromGitHub, lib }:
> +
> +rustPlatform.buildRustPackage rec {

Afaik, recursive attributes are only a thing in mkDerivation and some build-support functions, or am I missing something?
