From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-browser-transition: init at 0.1.3
Date: Sat, 24 May 2025 22:02:29 +0000
Message-ID: <409039.rc2105970052@nixpkgs.nixlore.dev>
In-Reply-To: <409039.rc2105895794@nixpkgs.nixlore.dev>
References: <409039@nixpkgs.nixlore.dev> <409039.rc2105895794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409039#discussion_r2105970052
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  obs-studio,
> +}:
> +
> +stdenv.mkDerivation rec {

Pushed an update to address the feedback.
