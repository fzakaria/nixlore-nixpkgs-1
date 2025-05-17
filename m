From: "The1Penguin" <The1Penguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkey-verification: init at 1.0.0
Date: Sat, 17 May 2025 20:49:19 +0000
Message-ID: <408049.rc2094206703@nixpkgs.nixlore.dev>
In-Reply-To: <408049.rc2094197426@nixpkgs.nixlore.dev>
References: <408049@nixpkgs.nixlore.dev> <408049.rc2094197426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408049#discussion_r2094206703
X-GitHub-Login: The1Penguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +
> +buildGoModule rec {

How would that be done in this case? I am quite new to making packages and Go is not usually my eco system of choice.
