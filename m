From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Thu, 06 Mar 2025 23:22:44 +0000
Message-ID: <380731.rc1984180161@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1983853921@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1983853921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1984180161
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,107 @@
> [...]
> +}:
> +let
> +  cfg = config.services.beszel-agent;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ BonusPlay ];
> +
> +  options.services.beszel-agent = {

I've pushed commits with this change, however they are not tested yet. I'll deploy them to my infra for testing soon-ish (tomorrow?)
