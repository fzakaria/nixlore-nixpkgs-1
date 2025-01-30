From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 19:52:51 +0000
Message-ID: <378103.rc1936198455@nixpkgs.nixlore.dev>
In-Reply-To: <378103.r2584887057@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev> <378103.r2584887057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#discussion_r1936198455
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15962,6 +15962,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  snarkvm = callPackage ../applications/blockchains/snarkvm { };

Don't add new packages to `all-packages.nix` - use the `pkgs/by-name` paradigm instead (see `pkgs/by-name/README.md`)
