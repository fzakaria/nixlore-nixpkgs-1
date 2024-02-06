From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 17:33:39 +0000
Message-ID: <286522.rc1480313833@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.3f650b567f57@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.3f650b567f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480313833
X-GitHub-Login: alois31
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

Can this be fixed now that everything is in-tree?
