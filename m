From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-24.05] postgresql_15: 15.8 -> 15.9
Date: Sat, 16 Nov 2024 14:17:27 +0000
Message-ID: <356466.rc1844986478@nixpkgs.nixlore.dev>
In-Reply-To: <356466.patch.ba7ccafdbcd1@nixpkgs.nixlore.dev>
References: <356466@nixpkgs.nixlore.dev> <356466.patch.ba7ccafdbcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356466#discussion_r1844986478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -119,13 +119,6 @@ let
> [...]
>        })
> -    ] ++ lib.optionals (atLeast "16") [
> -      # TODO: Remove this with the next set of minor releases
> -      (fetchpatch ({
> -          url = "https://github.com/postgres/postgres/commit/b27622c90869aab63cfe22159a459c57768b0fa4.patch";
> -          hash = "sha256-7G+BkJULhyx6nlMEjClcr2PJg6awgymZHr2JgGhXanA=";
> -          excludes = [ "doc/*" ];
> -        }))

That's the last one of those pieces gone - finally :)
