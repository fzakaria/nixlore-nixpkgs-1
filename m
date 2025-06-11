From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 10:07:53 +0000
Message-ID: <415640.rc2139745324@nixpkgs.nixlore.dev>
In-Reply-To: <415640.rc2139741058@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev> <415640.rc2139741058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#discussion_r2139745324
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -922,6 +922,13 @@ with lib.maintainers;
>      shortName = "NGI";
>    };
>  
> +  nixos-rebuild = {
> +    members = [ thiagokokada ];
> +    scope = "Maintain nixos-rebuild(-ng).";
> +    shortName = "nixos-rebuild";
> +    enableFeatureFreezePing = true;

Considering the criticality of `nixos-rebuild`, I think yes, at least for this first release cycle like you said.
