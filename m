From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/teams: explicitly specify a list of members
Date: Fri, 28 Feb 2025 15:58:39 +0000
Message-ID: <385792.rc1975648793@nixpkgs.nixlore.dev>
In-Reply-To: <385792.patch.47023a96abb1@nixpkgs.nixlore.dev>
References: <385792@nixpkgs.nixlore.dev> <385792.patch.47023a96abb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385792#discussion_r1975648793
X-GitHub-Login: GaetanLepage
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

I think that @rvolosatovs has been inactive for a while. Maybe we should consider dropping him?
(If he does not object, ofc)
