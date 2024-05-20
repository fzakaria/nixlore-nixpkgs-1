From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 20 May 2024 21:30:51 +0000
Message-ID: <313173.rc1607311657@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607063982@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607063982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607311657
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17180,7 +17180,7 @@ with pkgs;
>    };
>  
>    inherit (beam.interpreters)
> -    erlang erlang_27-rc3 erlang_26 erlang_25 erlang_24
> +    erlang erlang_27 erlang_26 erlang_25 erlang_24

> The following commit message doesn't follow nixpkgs guidelines on commit messages:
> 
> > erlang_27-rc3 -> erlang_27
> 
> When removing a package tag (erlang_27-rc3), add a warning (at aliases) for notifying users of such deprecation.
> 
> Split the different objectives:
> 
>     1. Add new erlang version (`erlang_27: init 27.x.x`)
> 
>     2. Upgrade main erlang (`erlang: erlang_27-rc3 -> erlang_27`)
> 
>     3. Remove erlang_27-rc3 (`erlang_27-rc3: remove`) => It should be an alias, to be turned into a warning on release and then to be removed after release. Minimally it should be a warning, such that the user gets some warning instead of a not found error.
> 
> 
> *Notice: The text inside parameters is the expected commit messages title.

Please, re-read this. ^
