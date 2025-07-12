From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sat, 12 Jul 2025 12:20:06 +0000
Message-ID: <348202.rc2202567977@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2202555125@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2202555125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2202567977
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +  ninja,
> +  pkg-config,
> +  curl,
> +  apple-sdk,
> +  openssl,
> +}:
> +let
> +  macro-utils-c = stdenv.mkDerivation {

They are not part of the SDK itself, and given that they are custom versions I opted to not expose them as regular attributes.
