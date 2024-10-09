From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 22:35:22 +0000
Message-ID: <347610.rc1794317523@nixpkgs.nixlore.dev>
In-Reply-To: <347610.patch.b01ca00aed65@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev> <347610.patch.b01ca00aed65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#discussion_r1794317523
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/OWNERS b/.github/OWNERS
> @@ -17,3 +12,382 @@
> [...]
> +# NixOS integration test driver
> +/nixos/lib/test-driver  @tfc
> +
> +# NixOS QEMU virtualisation
> +/nixos/modules/virtualisation/qemu-vm.nix           @raitobezarius
> +
> +# ACME
> +/nixos/modules/security/acme                @arianvp @flokli @aanderse @emilazy # no merge permission: @m1cr0man

This could be @NixOS/acme now :)
