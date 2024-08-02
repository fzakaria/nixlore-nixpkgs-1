From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Fri, 02 Aug 2024 11:20:17 +0000
Message-ID: <323381.rc1701715650@nixpkgs.nixlore.dev>
In-Reply-To: <323381.rc1694374951@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.rc1694374951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1701715650
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,60 @@
> [...]
> +, flutter
>  , gnome
> +, quickemu
>  }:
> -
> -stdenvNoCC.mkDerivation rec {
> +let
> +  runtimeBinDependencies = [ gnome.zenity ];

Rebased and renamed `gnome.zenity` to `zenity`.
