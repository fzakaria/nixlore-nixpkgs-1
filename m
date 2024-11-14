From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Thu, 14 Nov 2024 10:01:15 +0000
Message-ID: <355211.rc1841917023@nixpkgs.nixlore.dev>
In-Reply-To: <355211.patch.d3d033a38fc3@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.patch.d3d033a38fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1841917023
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  haskellPackages,
> +  fetchFromGitHub,
> +}:
> +
> +haskellPackages.mkDerivation {
> +  pname = "autosubst2";
> +  version = "unstable-2022-07-04";

Versions should start with a number (→ `0-unstable-2022-07-04`)
