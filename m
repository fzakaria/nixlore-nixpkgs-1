From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Tue, 10 Sep 2024 21:56:26 +0000
Message-ID: <341086.rc1752776808@nixpkgs.nixlore.dev>
In-Reply-To: <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1752776808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -218,6 +246,7 @@ in
>          TimeLow = cfg.timeLow;
>          TimeCritical = cfg.timeCritical;
>          TimeAction = cfg.timeAction;
> +        AllowRiskyCriticalPowerAction = cfg.allowRiskyCriticalPowerAction;

Ugh, we should really switch to RFC 42-style settings so that we do not need to keep adding the options forever like this. Opened https://github.com/NixOS/nixpkgs/issues/341107 for now
