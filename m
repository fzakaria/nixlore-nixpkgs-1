From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 21:26:43 +0000
Message-ID: <367011.rc1894690598@nixpkgs.nixlore.dev>
In-Reply-To: <367011.rc1894673101@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.rc1894673101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894690598
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -26,6 +26,7 @@
>    cudaPackages,
>    # Enable the Sun Grid Engine bindings
>    enableSGE ? false,
> +  enablePRRTE ? true,

This discussion is too messy.

> Is there any downside to making it configurable?

Please read carefully what @markuskowa wrote:

> prrte is never really disabled, only the external dependency).
