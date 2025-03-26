From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sync nix maintainers with reality
Date: Wed, 26 Mar 2025 08:21:16 +0000
Message-ID: <393331.rc2013602412@nixpkgs.nixlore.dev>
In-Reply-To: <393331.patch.2681649b3e74@nixpkgs.nixlore.dev>
References: <393331@nixpkgs.nixlore.dev> <393331.patch.2681649b3e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393331#discussion_r2013602412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -816,11 +816,14 @@ with lib.maintainers;
>      shortName = "Mercury Employees";
>    };
>  
> +  # same as https://github.com/orgs/NixOS/teams/nix-team
>    nix = {
>      members = [
>        eelco
> -      grahamc

cc @nbp and @grahamc I dropped you because you seem not to maintain nix in nixpkgs and you are not in the nix team.
