From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Wed, 30 Apr 2025 16:25:56 +0000
Message-ID: <402555.rc2069051390@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065111366@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2069051390
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    rsync
> +    perl
> +    wget
> +    llvmPackages.openmp
> +    zlib

seem like [it's enabled by default](https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh) so you don't need to add it
