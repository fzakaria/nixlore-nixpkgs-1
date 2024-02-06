From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 19:49:09 +0000
Message-ID: <286522.rc1480458202@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1480313833@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1480313833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480458202
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +    services.pipewire.enable = mkDefault true;
> +
> +    services.xserver.displayManager = {
> +      sessionPackages = [kdePackages.plasma-workspace];
> +      defaultSession = mkDefault "plasma";
> +    };
> +    services.xserver.displayManager.sddm = {
> +      # FIXME: extremely hacky wrapper

Done.
