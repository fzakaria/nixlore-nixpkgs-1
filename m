From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Fri, 06 Jun 2025 15:21:40 +0000
Message-ID: <414321.rc2132395821@nixpkgs.nixlore.dev>
In-Reply-To: <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2132395821
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -38,7 +38,7 @@
>    enablePlugin ? (lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform), # Whether to support user-supplied plug-ins
>    name ? "gcc",
>    libcCross ? null,
> -  threadsCross ? null, # for MinGW
> +  threadsCross ? { }, # for MinGW

Shouldn't this just be `threads`?
