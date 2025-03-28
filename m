From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 18:42:41 +0000
Message-ID: <392837.rc2019162941@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2019161357@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2019161357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019162941
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,174 @@
> [...]
> +    nyabinary
> +  ];
> +
> +  options = {
> +    services.desktopManager.cosmic = {
> +      enable = lib.mkEnableOption "Enable the COSMIC desktop environment";
> +
> +      xwayland.enable = lib.mkEnableOption "Xwayland support for `cosmic-comp`" // {

COSMIC should be uppercase in this case too
