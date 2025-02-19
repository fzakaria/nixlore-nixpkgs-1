From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Wed, 19 Feb 2025 11:22:43 +0000
Message-ID: <369375.rc1961498845@nixpkgs.nixlore.dev>
In-Reply-To: <369375.rc1957511172@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.rc1957511172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1961498845
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
>    };
>  
>    patches = [
> +    # these 3 patches fix nixosTests.rasdaemon for v0.8.2

the test itself (https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/nixos/tests/rasdaemon.nix) is pretty trivial though, I'm not sure how I could fix it

but I'll give it another try in a few days, maybe I'll find something I missed
