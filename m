From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 12:35:31 +0000
Message-ID: <291913.rc1510255783@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1510230032@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1510230032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510255783
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -356,7 +356,7 @@ in
>          pkgs.media-player-info
>        ];
>  
> -      services.xserver.displayManager.sddm = {
> +      services.displayManager.sddm = {

I don't mean moving Plasma 6 itself, but replacing `services.xserver.displayManager.sddm` by `sevices.displayManager.sddm`.
