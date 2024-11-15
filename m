From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Fri, 15 Nov 2024 06:54:27 +0000
Message-ID: <355211.rc1843270050@nixpkgs.nixlore.dev>
In-Reply-To: <355211.rc1841917023@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.rc1841917023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1843270050
X-GitHub-Login: cu1ch3n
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

Thanks! I changed it. I may also need to change the version number of packages maintained by me :D
