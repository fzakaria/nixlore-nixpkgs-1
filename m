From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidjson: 1.1.0 -> unstable-2024-04-09, rapidjson-unstable: drop
Date: Wed, 31 Jul 2024 10:15:45 +0000
Message-ID: <330698.rc1698266969@nixpkgs.nixlore.dev>
In-Reply-To: <330698.patch.50c332ebd9f0@nixpkgs.nixlore.dev>
References: <330698@nixpkgs.nixlore.dev> <330698.patch.50c332ebd9f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330698#discussion_r1698266969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1232,6 +1232,7 @@ mapAliases ({
>    radicle-upstream = throw "'radicle-upstream' was sunset, see <https://community.radworks.org/t/2962>"; # Added 2024-05-04
>    railway-travel = diebahn; # Added 2024-04-01
>    rambox-pro = rambox; # Added 2022-12-12
> +  rapidjson-unstable = lib.warn "'rapidjson-unstable' has been renamed to 'rapidjson'" rapidjson; # Added 2024-07-28

I think this is an antipattern because nixpkgs has a built-in way of disallowing the use of aliases.
