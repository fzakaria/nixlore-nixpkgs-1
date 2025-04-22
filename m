From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Tue, 22 Apr 2025 11:20:21 +0000
Message-ID: <383512.rc2053905255@nixpkgs.nixlore.dev>
In-Reply-To: <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r2053905255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  x11Support ? false,

Why do we need those options? Those features so not require extra dependencies. Why not compile everything in by default?
