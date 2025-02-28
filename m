From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 28 Feb 2025 07:01:19 +0000
Message-ID: <379095.rc1974907971@nixpkgs.nixlore.dev>
In-Reply-To: <379095.rc1973724129@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.rc1973724129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1974907971
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +      openssl
> +      libpulseaudio
> +      xorg.libX11
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      read -ra openssl_args < <(pkg-config --libs openssl)

Done.
