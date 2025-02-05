From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitchSqlite: init at 1.5.0
Date: Wed, 05 Feb 2025 19:08:22 +0000
Message-ID: <378734.rc1943525818@nixpkgs.nixlore.dev>
In-Reply-To: <378734.patch.62313ff35fb3@nixpkgs.nixlore.dev>
References: <378734@nixpkgs.nixlore.dev> <378734.patch.62313ff35fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378734#discussion_r1943525818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11104,6 +11104,10 @@ with pkgs;
>      postgresqlSupport = true;
>    }).overrideAttrs { pname = "sqitch-pg"; };
>  
> +  sqitchSqlite = (callPackage ../development/tools/misc/sqitch {
> +    sqliteSupport = true;
> +  }).overrideAttrs { pname = "sqitch-sqlite"; };

I don't see a point in having 3 of those. Why not just do sqitchFull and sqitch?
