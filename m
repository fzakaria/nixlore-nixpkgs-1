From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nv-codec-headers: recreate under by-name (try 2)
Date: Sun, 21 Jul 2024 22:52:33 +0000
Message-ID: <325517.rc1685827052@nixpkgs.nixlore.dev>
In-Reply-To: <325517.rc1685814369@nixpkgs.nixlore.dev>
References: <325517@nixpkgs.nixlore.dev> <325517.rc1685814369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325517#discussion_r1685827052
X-GitHub-Login: AndersonTorres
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

Yes.
This is the default since, well, a long time.

On the other hand, the only package that uses the default value for nvch is Handbrake:

https://github.com/NixOS/nixpkgs/blob/1d9c2c9b3e71b9ee663d11c5d298727dace8d374/pkgs/applications/video/handbrake/default.nix#L272
