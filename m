From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-fuota-server: init at 3.0.0-test.4-unstable-2024-04-02
Date: Fri, 15 Nov 2024 13:10:11 +0000
Message-ID: <353920.rc1843734930@nixpkgs.nixlore.dev>
In-Reply-To: <353920.rc1841489187@nixpkgs.nixlore.dev>
References: <353920@nixpkgs.nixlore.dev> <353920.rc1841489187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353920#discussion_r1843734930
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {

Fixed in a43a6ab4460c
