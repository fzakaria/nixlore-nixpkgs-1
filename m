From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Mon, 03 Feb 2025 17:10:56 +0000
Message-ID: <376889.rc1939746288@nixpkgs.nixlore.dev>
In-Reply-To: <376889.patch.32cd540d8959@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.patch.32cd540d8959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1939746288
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
> @@ -40,8 +40,22 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>      # Install the dylib on Darwin.
>      ./darwin-install.patch
> +    # Patch for libc++, drop in next update
> +    # https://issuetracker.google.com/issues/392934337

Would make more sense to link to the commit the patch is adapting, rather than indirectly through the closed issue.
