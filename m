From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Thu, 20 Feb 2025 16:37:30 +0000
Message-ID: <372528.rc1963958077@nixpkgs.nixlore.dev>
In-Reply-To: <372528.patch.94863496d770@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev> <372528.patch.94863496d770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#discussion_r1963958077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  systemd,
> +  scdoc,
> +}:
> +stdenv.mkDerivation {
> +  pname = "xdg-desktop-portal-termfilechooser";
> +  version = "0.4.0";
> +
> +  src = fetchgit {

This must use fetchFromGitHub
