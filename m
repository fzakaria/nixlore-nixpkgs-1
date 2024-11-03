From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 03 Nov 2024 23:30:51 +0000
Message-ID: <306767.rc1827092125@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1827092125
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      # perfect_dark, khrplatform.h, port/fast3d
> +      mit
> +      # tools/mkrom/gzip
> +      gpl3Plus
> +      # the project's original work is licensed under MIT
> +      # but a lot of it can be seen as a derivative work of an unfree piece of software
> +      # we account for that here
> +      unfree

Apologies, but I'm not well-versed in Nintendo emulation. Was this clean-room reverse-engineered? Does it actually redistribute any Perfect Dark code? Is it a fork of a proprietary emulator?
