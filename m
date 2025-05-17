From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkey-verification: init at 1.0.0
Date: Sat, 17 May 2025 21:01:56 +0000
Message-ID: <408049.rc2094209034@nixpkgs.nixlore.dev>
In-Reply-To: <408049.rc2094197426@nixpkgs.nixlore.dev>
References: <408049@nixpkgs.nixlore.dev> <408049.rc2094197426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408049#discussion_r2094209034
X-GitHub-Login: ethancedwards8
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

Don't worry about it then :) it's just a new pattern some reviewers prefer but its not required yet
