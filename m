From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 00:22:37 +0000
Message-ID: <338697.rc1739938814@nixpkgs.nixlore.dev>
In-Reply-To: <338697.r2274158027@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.r2274158027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1739938814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aces_container/default.nix b/pkgs/by-name/ac/aces_container/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "Reference Implementation of SMPTE ST2065-4";
> +    homepage = "https://github.com/ampas/aces_container";
> +    license = lib.licenses.unfree; # FIXME: nix-init did not find a license

This needs a new entry in `licenses.nix`, then refer to it here.
SPDX info is available at https://spdx.org/licenses/AMPAS.html
