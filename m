From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Wed, 26 Mar 2025 23:56:19 +0000
Message-ID: <393448.rc2015151028@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2015137252@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2015137252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015151028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,

No strict authoritative rule (like for many other things, unfortunately), hence the nit mention.
The most common pattern is to have the items sorted by order of apparition in the derivation, with the exception of `lib` and `stdenv` which should remain at the top.
