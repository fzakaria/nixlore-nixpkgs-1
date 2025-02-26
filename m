From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 22:32:19 +0000
Message-ID: <384740.rc1972516659@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1972256965@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1972256965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972516659
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  unpackPhase = "tar -xzf $src";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin
> +    cp -r rooarr-setup/rooarr-bin/* $out/lib/

neat!
