From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwlb: add option to set custom config.h
Date: Fri, 18 Oct 2024 07:25:16 +0000
Message-ID: <349363.rc1806008544@nixpkgs.nixlore.dev>
In-Reply-To: <349363.patch.e42bafccd5a3@nixpkgs.nixlore.dev>
References: <349363@nixpkgs.nixlore.dev> <349363.patch.e42bafccd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349363#discussion_r1806008544
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -3,17 +3,22 @@
> [...]
> +  # Configurable options
> +  configH ? null,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "dwlb";
> -  version = "0-unstable-2024-05-16";
> +  version = "1-unstable-2024-05-16";

What is this for?
