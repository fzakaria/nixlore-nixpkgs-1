From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Sat, 02 Nov 2024 14:30:17 +0000
Message-ID: <352905.rc1826579407@nixpkgs.nixlore.dev>
In-Reply-To: <352905.rc1826051255@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.rc1826051255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826579407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -845,9 +845,10 @@ with lib.maintainers;
>    };
>  
>    postgres = {
> -    members = [ thoughtpolice ];
> +    members = [ thoughtpolice ma27 wolfgangwalther ];
>      scope = "Maintain the PostgreSQL package and plugins along with the NixOS module.";

Not synced with this file, but any committer can create a new team, but you'll have to ask in https://matrix.to/#/%23org_owners:nixos.org to have it be given Nixpkgs read/triage permission, which is required to be requested for reviews and OWNERS
