From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix build with gcc14
Date: Fri, 03 Jan 2025 14:33:42 +0000
Message-ID: <370260.rc1901840542@nixpkgs.nixlore.dev>
In-Reply-To: <370260.patch.33d9405f9d42@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev> <370260.patch.33d9405f9d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260#discussion_r1901840542
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "http://ronja.twibright.com/optar.tgz";
> -    sha256 = "10lr31k3xfcpa6vxkbl3abph7j3gks2210489khnnzmhmfdnm1a4";
> +    hash = "sha256-RIVqm6uwfmvhTIiAIISeb8gD71KDrtm3UZe5PmYYmYI=";
>    };

If upstream updates this in‐place and there are no versioned URLs, we should use a Wayback Machine URL for stability. (And presumably bump the `version`, if there are substantive changes?)
