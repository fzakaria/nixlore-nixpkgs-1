From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Tue, 10 Feb 2026 10:11:09 +0000
Message-ID: <415633.rc2787035318@nixpkgs.nixlore.dev>
In-Reply-To: <415633.patch.d8c6c327f43c@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev> <415633.patch.d8c6c327f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#discussion_r2787035318
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      MI_SECURE = secureBuild;
>      MI_BUILD_SHARED = stdenv.hostPlatform.hasSharedLibraries;
>      MI_LIBC_MUSL = stdenv.hostPlatform.libc == "musl";
> +    MI_LOCAL_DYNAMIC_TLS = localDynamicTLS;

What is the downside of enabling this, aka why does it need to be configured?
