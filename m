From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 18:34:25 +0000
Message-ID: <294194.rc1518641891@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1518640931@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1518640931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518641891
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -357,10 +357,12 @@ rec {
>  
>        Takes an attribute set `attrs` and returns a scope that extends the original scope.
>  
> -    - `overrideScope` (`(AttrSet -> AttrSet) -> scope`)
> +    - `overrideScope` (`(scope -> scope -> AttrSet) -> scope`)

It does. This is how `extends g f` works.
