From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sun, 25 Feb 2024 16:29:41 +0000
Message-ID: <283123.rc1501854323@nixpkgs.nixlore.dev>
In-Reply-To: <283123.rc1501851094@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.rc1501851094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501854323
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -173,6 +173,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `cudaPackages` package scope has been updated to `cudaPackages_12`.
>  
> +- Ada packages (libraries and tools) are now in the gnatPackages scope. gnatPackages uses the default gnat compiler, gnat12Packackages and gnat13Packages uses the respective compiler version. Gnatprove is build in the version of the compiler.

Done
