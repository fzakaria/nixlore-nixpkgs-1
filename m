From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add nix-team to CODEOWNERS
Date: Wed, 21 Aug 2024 06:18:04 +0000
Message-ID: <336270.rc1724456503@nixpkgs.nixlore.dev>
In-Reply-To: <336270.patch.b6c51f78845f@nixpkgs.nixlore.dev>
References: <336270@nixpkgs.nixlore.dev> <336270.patch.b6c51f78845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336270#discussion_r1724456503
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -75,8 +75,8 @@
>  # @raitobezarius is not "code owner", but is listed here to be notified of changes
>  # pertaining to the Nix package manager.
>  # i.e. no authority over those files.
> -pkgs/tools/package-management/nix/                    @raitobezarius
> -nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius
> +pkgs/tools/package-management/nix/                    @raitobezarius @NixOS/nix-team

Mhm. Do teams not work on this level? We also got @NixOS/security up there.
