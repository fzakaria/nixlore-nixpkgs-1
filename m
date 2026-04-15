From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 22:04:38 +0000
Message-ID: <424464.rc3089645831@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc3089028154@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc3089028154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089645831
X-GitHub-Login: mweinelt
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

Huh, sorry. that came out wrong. I was pointing at `stdenv` and `fetchFromGitHub`.
