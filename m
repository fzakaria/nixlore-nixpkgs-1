From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 00:10:13 +0000
Message-ID: <306767.rc1580272849@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580272849
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  hardeningDisable = [ "format" ]; # otherwise fails to build
> +
> +  makeFlags = [
> +    "TARGET_PLATFORM=i686-linux" # the project is 32-bit only for now
> +  ];

upstream supports three different versions through ROMID, and a DEBUG flag for a debug menu. Perhaps for a later PR.
