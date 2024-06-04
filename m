From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add @NixOS/acme
Date: Tue, 04 Jun 2024 19:08:14 +0000
Message-ID: <317261.rc1626488020@nixpkgs.nixlore.dev>
In-Reply-To: <317261.rc1626478909@nixpkgs.nixlore.dev>
References: <317261@nixpkgs.nixlore.dev> <317261.rc1626478909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317261#discussion_r1626488020
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -103,6 +103,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @ma27
>  # NixOS QEMU virtualisation
>  /nixos/virtualisation/qemu-vm.nix           @raitobezarius
>  
> +# ACME
> +/nixos/modules/security/acme                @arianvp @flokli @m1cr0man @aanderse @emilazy

Agreed. there's an issue tracking this feature request here : https://github.com/NixOS/ofborg/issues/568
