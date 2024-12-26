From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Thu, 26 Dec 2024 12:49:06 +0000
Message-ID: <357220.rc1897901237@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#discussion_r1897901237
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/art-standalone/default.nix b/pkgs/development/libraries/art-standalone/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    bionic-translation
> +    expat
> +    icu
> +    libbsd
> +    libcap
> +    lz4
> +    openssl
> +    wolfssl

AFAIR not using a specifically JNI-enabled wolfssl (built with `-enable-jni`) breaks something down the line
