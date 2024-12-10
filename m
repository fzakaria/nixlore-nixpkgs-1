From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Tue, 10 Dec 2024 05:36:52 +0000
Message-ID: <363556.rc1877350145@nixpkgs.nixlore.dev>
In-Reply-To: <363556.rc1876873949@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.rc1876873949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1877350145
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tenere";
> +  rev = "0f3181a";
> +  version = "0.11.2-${rev}";

> Question, does this mean the package ends up in nixos-unstable rather than release-25.05 for example?

Nope, this will be included all branches it's merged into -- which could be unstable (currently 25.05) or stable (24.11)
