From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 21:29:38 +0000
Message-ID: <424464.rc3089482790@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc3089028154@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc3089028154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089482790
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -0,0 +1,69 @@
> +{
> +  buildGoModule,
> +  navidrome,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  zip,

Used on [line 47](https://github.com/NixOS/nixpkgs/pull/424464/changes#diff-07e64078b19bd99c376c795905bfaa2425a1ef32c5282330ee637787e20be247R47) in `postInstall`
