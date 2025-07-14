From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 14:57:09 +0000
Message-ID: <421163.rc2205153839@nixpkgs.nixlore.dev>
In-Reply-To: <421163.patch.c6299b550623@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev> <421163.patch.c6299b550623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#discussion_r2205153839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -3,12 +3,12 @@
> [...]
>    fetchFromGitHub,
> -  fetchpatch2,
>    kernel,
>  }:
>  
>  let
>    version = "6.30.223.271";
> +  release = "57";

Would be nice to have a comment explaining what this is, so it doesn't need to be tracked down in the blame.
