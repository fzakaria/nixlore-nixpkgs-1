From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: Fix some unstableGitUpdater users
Date: Thu, 09 May 2024 05:23:18 +0000
Message-ID: <309375.rc1594978711@nixpkgs.nixlore.dev>
In-Reply-To: <309375.patch.5ae0b96fa2a5@nixpkgs.nixlore.dev>
References: <309375@nixpkgs.nixlore.dev> <309375.patch.5ae0b96fa2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309375#discussion_r1594978711
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "klipper";
> -  version = "unstable-2024-04-20";
> +  version = "0.12.0-unstable-2024-04-20";
>  
>    src = fetchFromGitHub {
>      owner = "KevinOConnor";

note: repo relocated to https://github.com/Klipper3d/klipper
