From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: 14.1.1 -> 14.3.0, teleport_13: 13.4.5 -> 13.4.14, teleport_12: 12.4.23 -> 12.4.32
Date: Thu, 04 Jan 2024 21:55:39 +0000
Message-ID: <278166.rc1442288800@nixpkgs.nixlore.dev>
In-Reply-To: <278166.rc1439100450@nixpkgs.nixlore.dev>
References: <278166@nixpkgs.nixlore.dev> <278166.rc1439100450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278166#discussion_r1442288800
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/12/default.nix b/pkgs/servers/teleport/12/default.nix
> @@ -1,19 +1,17 @@
> [...]
> -      "rdp-rs-0.1.0" = "sha256-n4x4w7GZULxqaR109das12+ZGU0xvY3wGOTWngcwe4M=";
> +      "rdp-rs-0.1.0" = "sha256-4NbAsEmyUdmBcHuzx+SLQCGKICC4V4FX4GTK2SzyHC0=";
>      };
>    };
>    extPatches = [
>      # https://github.com/NixOS/nixpkgs/issues/120738
>      ../tsh.patch
> -    # https://github.com/NixOS/nixpkgs/issues/132652

Thanks for the note :+1:
