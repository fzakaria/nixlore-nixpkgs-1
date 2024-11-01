From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Fri, 01 Nov 2024 18:21:50 +0000
Message-ID: <352905.rc1826155423@nixpkgs.nixlore.dev>
In-Reply-To: <352905.rc1826051255@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.rc1826051255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826155423
X-GitHub-Login: Ma27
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

Don't we need a GH group for that?
cc @infinisil 
whom to ping for that btw?
