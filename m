From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Sat, 13 Apr 2024 11:02:37 +0000
Message-ID: <303497.rc1563955176@nixpkgs.nixlore.dev>
In-Reply-To: <303497.patch.f54620d0891d@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev> <303497.patch.f54620d0891d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#discussion_r1563955176
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
> @@ -26,7 +26,7 @@ let
>    self = {
>      addonDir = "/share/kodi/addons";
>  
> -    rel = "Nexus";
> +    rel = "Omega";

Do you think it would be advantageous to rename `rel` to `release`? It took me quite a while to figure that out (when looking at the packages).
