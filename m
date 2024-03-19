From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel-rust: init at 9.2.2
Date: Tue, 19 Mar 2024 14:03:19 +0000
Message-ID: <289652.rc1530436532@nixpkgs.nixlore.dev>
In-Reply-To: <289652.patch.6b8aa0f65d20@nixpkgs.nixlore.dev>
References: <289652@nixpkgs.nixlore.dev> <289652.patch.6b8aa0f65d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289652#discussion_r1530436532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel-rust/package.nix b/pkgs/by-name/ws/wstunnel-rust/package.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "wstunnel-rust";
> +  version = "9.2.2";

Please update to https://github.com/erebe/wstunnel/releases/tag/v9.2.4
