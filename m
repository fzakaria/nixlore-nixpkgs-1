From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Tue, 02 Jul 2024 16:40:22 +0000
Message-ID: <323762.rc1662852724@nixpkgs.nixlore.dev>
In-Reply-To: <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev> <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1662852724
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "phraze";
> +  version = "0.3.10";

New release dropped 2 hours ago if you'd like to combine it in this PR: https://github.com/sts10/phraze/releases/tag/v0.3.11
