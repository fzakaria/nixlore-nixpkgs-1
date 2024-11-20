From: "Henriquelay" <Henriquelay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Wed, 20 Nov 2024 19:45:49 +0000
Message-ID: <357431.rc1850888901@nixpkgs.nixlore.dev>
In-Reply-To: <357431@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1850888901
X-GitHub-Login: Henriquelay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/default.nix b/pkgs/by-name/fa/factorio_achievement_enabler/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  lib,
> +}:
> +stdenv.mkDerivation {
> +  pname = "FAE_Linux";
> +  version = "v0.2.0";

Good catch, thanks!
