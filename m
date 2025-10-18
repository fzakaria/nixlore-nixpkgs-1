From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 07:26:58 +0000
Message-ID: <424464.rc2441736810@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2441736810
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/example-builder.nix b/pkgs/by-name/na/navidrome/plugins/example-builder.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +{
> +  buildGo124Module,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  navidrome,
> +}:

These can probably be joined into a single set of args, just move the `inherit name` to the outer attrset.
