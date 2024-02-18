From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Sun, 18 Feb 2024 11:37:53 +0000
Message-ID: <289546.rc1493745636@nixpkgs.nixlore.dev>
In-Reply-To: <289546.rc1493741394@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev> <289546.rc1493741394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#discussion_r1493745636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myrescue/package.nix b/pkgs/by-name/my/myrescue/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  patches = [
> +    ./0001-darwin-build-fixes.patch
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp myrescue $out/bin/

i use install when it makes sense. not sure if there is a policy one way or the other.
