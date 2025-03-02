From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/teams: explicitly specify a list of members
Date: Sun, 02 Mar 2025 10:53:53 +0000
Message-ID: <385792.rc1976597653@nixpkgs.nixlore.dev>
In-Reply-To: <385792.rc1975648793@nixpkgs.nixlore.dev>
References: <385792@nixpkgs.nixlore.dev> <385792.rc1975648793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385792#discussion_r1976597653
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

I'm not sure I agree.
Figsoda has been inactive for several months and I think we should remove him from the list of maintainers.
Of course, this has nothing to do with the outstanding work that he has done for nixpkgs and `vimPlugins` in particular.
I think that it is preferable to trim this list to the set of *active* maintainers who should be pinged/contacted to deal with issues.
