From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/teams: explicitly specify a list of members
Date: Fri, 28 Feb 2025 22:39:12 +0000
Message-ID: <385792.rc1976085289@nixpkgs.nixlore.dev>
In-Reply-To: <385792.rc1975648793@nixpkgs.nixlore.dev>
References: <385792@nixpkgs.nixlore.dev> <385792.rc1975648793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385792#discussion_r1976085289
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -831,7 +831,14 @@ with lib.maintainers;
> [...]
> -    members = [ ];
> +    members = [
> +      GaetanLepage
> +      figsoda
> +      khaneliman
> +      mrcjkb
> +      perchun
> +      rvolosatovs

I might be wrong but I think @figsoda too.
