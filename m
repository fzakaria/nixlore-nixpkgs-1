From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Thu, 12 Sep 2024 11:20:11 +0000
Message-ID: <341086.rc1756661050@nixpkgs.nixlore.dev>
In-Reply-To: <341086.rc1752776808@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.rc1752776808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1756661050
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -218,6 +246,7 @@ in
>          TimeLow = cfg.timeLow;
>          TimeCritical = cfg.timeCritical;
>          TimeAction = cfg.timeAction;
> +        AllowRiskyCriticalPowerAction = cfg.allowRiskyCriticalPowerAction;

That does indeed seem like better way of doing things.
