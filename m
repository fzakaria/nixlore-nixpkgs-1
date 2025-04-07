From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ygot: init at 0.30.0
Date: Mon, 07 Apr 2025 17:03:34 +0000
Message-ID: <396432.rc2031657576@nixpkgs.nixlore.dev>
In-Reply-To: <396432.rc2031554062@nixpkgs.nixlore.dev>
References: <396432@nixpkgs.nixlore.dev> <396432.rc2031554062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396432#discussion_r2031657576
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygot/package.nix b/pkgs/by-name/yg/ygot/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

finalAttrs makes it easier to override and doesn't introduce the entire attrset into the scope, [here's a comparison of them](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)
