From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Mon, 21 Oct 2024 09:18:16 +0000
Message-ID: <349656.rc1808401421@nixpkgs.nixlore.dev>
In-Reply-To: <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev> <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656#discussion_r1808401421
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  iproute2,
> +  util-linux,
> +  coreutils,
> +  usbutils,
> +  pciutils,
> +}:
> +
> +#stdenv.mkDerivation rec {

This probably should be removed.
