From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Thu, 22 Feb 2024 23:32:33 +0000
Message-ID: <290458.rc1500066823@nixpkgs.nixlore.dev>
In-Reply-To: <290458.rc1498292885@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.rc1498292885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1500066823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libGLU
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/opt/furmark

The binaries should definitely be in $out/bin, the libs in $out/lib and the rest probably in $out/share/furmark
