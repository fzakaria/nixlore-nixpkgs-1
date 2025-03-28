From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 19:03:45 +0000
Message-ID: <392837.rc2019188648@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019188648
X-GitHub-Login: JohnRTitor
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

OT of this PR: since you guys will be maintaining these modules and packages, I think it would be better to have a github team and take ownership, but that's a long way to go, let's get these in first.
