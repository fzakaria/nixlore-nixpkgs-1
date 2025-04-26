From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws-protocol: init at 1.4.0
Date: Sat, 26 Apr 2025 11:39:16 +0000
Message-ID: <393027.rc2061266837@nixpkgs.nixlore.dev>
In-Reply-To: <393027.rc2061091626@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev> <393027.rc2061091626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027#discussion_r2061266837
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  boost186,

Makes sense! It'd be great if upstream eventually updated to Boost 1.87, but this isn't a blocker for this PR.
