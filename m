From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpitPlugins.cockpit-machines: init at 323
Date: Wed, 20 Nov 2024 13:18:49 +0000
Message-ID: <357323.rc1850303082@nixpkgs.nixlore.dev>
In-Reply-To: <357323.patch.709ce890ae0f@nixpkgs.nixlore.dev>
References: <357323@nixpkgs.nixlore.dev> <357323.patch.709ce890ae0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357323#discussion_r1850303082
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix b/pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nodejs,
> +  gettext,
> +  writeShellScriptBin,
> +  fetchFromGitHub,
> +  gitUpdater,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Introduce the scope and this package in 2 separate commits.
