From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Wed, 30 Apr 2025 11:40:47 +0000
Message-ID: <400417.rc2068491409@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2065023614@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2065023614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2068491409
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      };
> +      sourceRoot = ".";
> +      nativeBuildInputs = [ autoPatchelfHook ];
> +      buildInputs = [ gccForLibs.lib ];
> +      installPhase = ''
> +        runHook preInstall
> +        mkdir -p $out/bin
> +        install -m 755 sui* move-analyzer $out/bin

Thanks for all the advice and the comments I'll make some changes today and put it all together.
