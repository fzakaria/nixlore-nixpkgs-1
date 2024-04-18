From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-serve: init at 0.2.0
Date: Thu, 18 Apr 2024 10:53:44 +0000
Message-ID: <304618.rc1570482712@nixpkgs.nixlore.dev>
In-Reply-To: <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev> <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618#discussion_r1570482712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-serve/package.nix b/pkgs/by-name/qu/quick-serve/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      libxkbcommon
> +      vulkan-loader
> +      zstd
> +      gtk3
> +      libGL
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit

Please use with here
