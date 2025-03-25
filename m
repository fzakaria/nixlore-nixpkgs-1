From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Tue, 25 Mar 2025 21:56:28 +0000
Message-ID: <380731.rc2012994525@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1997640784@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1997640784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2012994525
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,95 @@
> [...]
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    BonusPlay
> +    arunoruto
> +  ];
> +
> +  options.services.beszel.agent = {

I haven't tested the commit, but iirc `cfg.environment` has to be a string, so I added `toInt` :)
