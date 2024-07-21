From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nv-codec-headers: recreate under by-name (try 2)
Date: Sun, 21 Jul 2024 21:23:44 +0000
Message-ID: <325517.rc1685814369@nixpkgs.nixlore.dev>
In-Reply-To: <325517.patch.c7316ef96bcb@nixpkgs.nixlore.dev>
References: <325517@nixpkgs.nixlore.dev> <325517.patch.c7316ef96bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325517#discussion_r1685814369
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nv-codec-headers/package.nix b/pkgs/by-name/nv/nv-codec-headers/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  callPackage,
> +  stdenvNoCC,
> +  # Configurable options
> +  majorVersion ? "9",

So just to confirm, `nv-codec-headers == nv-codec-headers-9` right?
