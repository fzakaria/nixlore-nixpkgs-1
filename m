From: "armadilloT" <armadilloT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Wed, 30 Apr 2025 03:38:51 +0000
Message-ID: <402555.rc2067802430@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065111366@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2067802430
X-GitHub-Login: armadilloT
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

legend thanks. that explanation is a million times clearer than anything else i've read.

I've noticed that the shebangs are automatically altered to point to nix store (at least on my system), so should I still include patchSheBangs regardless for convention/consistency/reproducibility sake?
