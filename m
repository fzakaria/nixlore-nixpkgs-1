From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highctidh: init at 1.0.2025051200
Date: Sun, 30 Aug 2026 01:41:18 +0000
Message-ID: <394284.rc3888186576@nixpkgs.nixlore.dev>
In-Reply-To: <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev> <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284#discussion_r3888186576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libhighctidh_${toString fieldSize}";
> +  version = "1.0.2025051200";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchgit {

Please use fetchFromCodeberg
