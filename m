From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 20:25:50 +0000
Message-ID: <392837.rc2019304240@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2019188648@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2019188648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019304240
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,174 @@
> [...]
> +  cfg = config.services.desktopManager.cosmic;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    thefossguy
> +    HeitorAugustoLN
> +    nyabinary
> +  ];

Yeah, I've been thinking of doing it after COSMIC gets a stable release, or at least a beta release
