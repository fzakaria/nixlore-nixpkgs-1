From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovi-tool: init at 2.2.0
Date: Mon, 10 Mar 2025 19:39:54 +0000
Message-ID: <383196.rc1987912486@nixpkgs.nixlore.dev>
In-Reply-To: <383196@nixpkgs.nixlore.dev>
References: <383196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383196#discussion_r1987912486
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi_tool/package.nix b/pkgs/by-name/do/dovi_tool/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  fontconfig,
> +  nix-update-script,

Please, sort the inputs by order of apparition in the derivation (except for `lib` which should be at the top).
