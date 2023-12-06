From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron-cpp: init at 1.42.1
Date: Wed, 06 Dec 2023 23:24:20 +0000
Message-ID: <268707.rc1418101998@nixpkgs.nixlore.dev>
In-Reply-To: <268707.patch.0889431a75ef@nixpkgs.nixlore.dev>
References: <268707@nixpkgs.nixlore.dev> <268707.patch.0889431a75ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268707#discussion_r1418101998
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +        -DAERON_SYSTEM_TESTS=OFF \
> +        -DAERON_BUILD_SAMPLES=OFF \
> +        -DCMAKE_INSTALL_PREFIX:PATH=../../install \
> +        ../..
> +    )
> +  '';
> +
> +  buildPhase = ''

Please add `runHook preBuild` and `runHook postBuild`
