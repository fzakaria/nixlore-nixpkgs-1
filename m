From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Wed, 04 Sep 2024 07:09:17 +0000
Message-ID: <298209.rc1743188768@nixpkgs.nixlore.dev>
In-Reply-To: <298209.rc1742627104@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.rc1742627104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1743188768
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  name = "chirpstack-fuota-server";

You should use the current standard for unstable versions. Since there isn't any tagged release that would be `0-unstable-YYYY-MM-DD`. With the author date of the latest commit you're packaging.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
