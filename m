From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 18:23:26 +0000
Message-ID: <277116.rc1465373281@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465373281
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv

`stdenv`, `buildPackages`, `pkg-config` are apparently not required, I guess they can be removed.
