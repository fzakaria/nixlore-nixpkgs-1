From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbping: init at 0.6.1
Date: Mon, 09 Feb 2026 18:19:21 +0000
Message-ID: <369929.rc2783947646@nixpkgs.nixlore.dev>
In-Reply-To: <369929.patch.2e0ff149e718@nixpkgs.nixlore.dev>
References: <369929@nixpkgs.nixlore.dev> <369929.patch.2e0ff149e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369929#discussion_r2783947646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbping/package.nix b/pkgs/by-name/nb/nbping/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +let

I think we can use finalAttrs here which is overhaul nicer
