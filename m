From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Fri, 01 Nov 2024 18:24:08 +0000
Message-ID: <352905.rc1826157628@nixpkgs.nixlore.dev>
In-Reply-To: <352905.rc1826051255@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.rc1826051255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826157628
X-GitHub-Login: wolfgangwalther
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

Ah, I see, I might have mis-understood the term "team".

In any case, we could still add all team members manually to the `ci/OWNERS` file - even me as a non-committer, from what I understood with the OWNERS change.
