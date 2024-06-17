From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 17:55:40 +0000
Message-ID: <320475.rc1643196855@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.8cd627305bdd@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.8cd627305bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643196855
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/lib/default.nix b/pkgs/os-specific/bsd/freebsd/lib/default.nix
> @@ -15,4 +19,61 @@
>      .${stdenv'.hostPlatform.parsed.cpu.name} or stdenv'.hostPlatform.parsed.cpu.name;
>  
>    install-wrapper = builtins.readFile ../../lib/install-wrapper.sh;
> +
> +  filterPatches =

This is too long. Can it be at least documented?
