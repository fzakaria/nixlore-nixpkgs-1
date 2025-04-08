From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: 0.0.20230223 -> 0-unstable-2023-12-11; unbreak
Date: Tue, 08 Apr 2025 19:16:35 +0000
Message-ID: <396987.rc2033880201@nixpkgs.nixlore.dev>
In-Reply-To: <396987.rc2033875157@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev> <396987.rc2033875157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987#discussion_r2033880201
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,25 +2,25 @@
> [...]
> +  # testers,
>    wireguard-go,
>  }:
>  
>  buildGoModule rec {
>    pname = "wireguard-go";
> -  version = "0.0.20230223";
> +  version = "0-unstable-2023-11-10";

afaik commit date is what matters, but the language in the docs isn't totally clear: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?plain=1#L391
