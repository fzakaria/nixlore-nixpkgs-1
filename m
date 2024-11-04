From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_1: warn about impending deprecation
Date: Mon, 04 Nov 2024 12:56:45 +0000
Message-ID: <352402.rc1827690396@nixpkgs.nixlore.dev>
In-Reply-To: <352402.rc1827689876@nixpkgs.nixlore.dev>
References: <352402@nixpkgs.nixlore.dev> <352402.rc1827689876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352402#discussion_r1827690396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
> @@ -9,6 +9,7 @@
>  let
>    stdenv' = if kernel == null then stdenv else kernel.stdenv;
>  in
> +lib.warn "zfs_2_1 is likely to become unsupported soon by upstream, and may be removed from NixOS 24.11, consider migrating to zfs_2_2"

Maybe we should just remove it instead?
