From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Mon, 08 Apr 2024 12:15:08 +0000
Message-ID: <292872.rc1555719245@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1549163983@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1549163983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1555719245
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lomiri.nix b/nixos/modules/programs/lomiri.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +    services.telepathy.enable = true;
> +
> +    services.xserver.displayManager.lightdm.enable = lib.mkDefault true;
> +    services.xserver.displayManager.lightdm.greeters.lomiri.enable = lib.mkDefault true;
> +    services.xserver.displayManager.defaultSession = lib.mkDefault "lomiri";
> +    services.xserver.displayManager.sessionPackages = with pkgs.lomiri; [ lomiri-session ];
> +    services.xserver.updateDbusEnvironment = true;

Will drop it from here.
