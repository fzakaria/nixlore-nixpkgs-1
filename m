From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environment option
Date: Tue, 23 Apr 2024 09:58:35 +0000
Message-ID: <306143.rc1575988697@nixpkgs.nixlore.dev>
In-Reply-To: <306143.patch.07bd1dc94e06@nixpkgs.nixlore.dev>
References: <306143@nixpkgs.nixlore.dev> <306143.patch.07bd1dc94e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306143#discussion_r1575988697
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -149,6 +158,7 @@ in {
>        wantedBy = [ "multi-user.target" ];
>        startLimitIntervalSec = 86400;
>        startLimitBurst = 5;
> +      environment = {} // cfg.environment;

you dont need the `{} //` do you ?
