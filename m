From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Fri, 03 May 2024 20:00:58 +0000
Message-ID: <308426.rc1589676981@nixpkgs.nixlore.dev>
In-Reply-To: <308426.rc1588969597@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.rc1588969597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1589676981
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  installPhase =
> +  ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    ls

Removed. That was a thing for testing that I forgot about
