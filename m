From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxwitness-client: init at 6.0.3.40736
Date: Wed, 02 Jul 2025 13:57:41 +0000
Message-ID: <421568.rc2180137991@nixpkgs.nixlore.dev>
In-Reply-To: <421568.rc2179912478@nixpkgs.nixlore.dev>
References: <421568@nixpkgs.nixlore.dev> <421568.rc2179912478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421568#discussion_r2180137991
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  nxwitness_client = stdenv.mkDerivation (finalAttrs: {
> +    inherit buildInputs meta;
> +    pname = "nxwitness-client";
> +    version = "${version}.${build}";
> +
> +    src = fetchurl {
> +      url = "https://updates.networkoptix.com/default/${build}/linux/${finalAttrs.pname}-${finalAttrs.version}-linux_x64.deb";

Fixed.
