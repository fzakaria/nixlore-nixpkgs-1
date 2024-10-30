From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Maintain nixos/nixpkgs modules
Date: Wed, 30 Oct 2024 10:30:32 +0000
Message-ID: <343243.rc1822323256@nixpkgs.nixlore.dev>
In-Reply-To: <343243.patch.cd559d2b4cae@nixpkgs.nixlore.dev>
References: <343243@nixpkgs.nixlore.dev> <343243.patch.cd559d2b4cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343243#discussion_r1822323256
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -100,6 +100,8 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  /nixos/lib/eval-config.nix                            @infinisil
>  /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
>  /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
> +/nixos/modules/misc/nixpkgs.nix                       @roberth
> +/nixos/modules/misc/nixpkgs/read-only.nix             @roberth

This is done via `OWNERS`
