From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 8.4.240320 -> 9.0sp1
Date: Thu, 20 Feb 2025 01:26:58 +0000
Message-ID: <382513.rc1962675055@nixpkgs.nixlore.dev>
In-Reply-To: <382513.rc1961442775@nixpkgs.nixlore.dev>
References: <382513@nixpkgs.nixlore.dev> <382513.rc1961442775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382513#discussion_r1962675055
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -16,51 +15,24 @@
> [...]
> +  version = "9.0sp1";
>  
>    src = fetchurl {
> -    inherit (srcs.${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}"))
> -      urls
> -      sha256
> -      ;
> +    url = "https://archive.org/download/ida-free-pc_90sp1_x64linux/ida-free-pc_90sp1_x64linux.run";

Please checkout meta.platforms, darwin not working at all : )
