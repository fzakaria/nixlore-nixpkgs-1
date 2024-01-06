From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.3.8 -> 0.4.1
Date: Sat, 06 Jan 2024 14:19:03 +0000
Message-ID: <278557.rc1443772806@nixpkgs.nixlore.dev>
In-Reply-To: <278557.patch.7305f5876bd3@nixpkgs.nixlore.dev>
References: <278557@nixpkgs.nixlore.dev> <278557.patch.7305f5876bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278557#discussion_r1443772806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "appflowy";
> -  version = "0.3.8";
> +  version = "0.4.1";
>  
>    src = fetchzip {
> -    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-${version}-linux-x86_64.tar.gz";
> -    hash = "sha256-3ICeKSqzx1zp/KpaAFl9qLSaugWm4HZrKjrDCWz9ok4=";
> +    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-x86_64-unknown-linux-gnu-x86_64.tar.gz";

The link returns HTTP 404.

https://cache.nixos.org/log/3bmpmjpssd5414vnksy72bkc7m02ahaz-source.drv
https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.4.1
