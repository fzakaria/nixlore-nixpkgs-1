From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Sat, 02 Nov 2024 14:40:55 +0000
Message-ID: <352905.rc1826581225@nixpkgs.nixlore.dev>
In-Reply-To: <352905.patch.c65705940af7@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.patch.c65705940af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826581225
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -226,10 +226,10 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
> [...]
> -/pkgs/servers/sql/postgresql @thoughtpolice
> -/nixos/modules/services/databases/postgresql.md @thoughtpolice
> -/nixos/modules/services/databases/postgresql.nix @thoughtpolice
> -/nixos/tests/postgresql.nix @thoughtpolice
> +/pkgs/servers/sql/postgresql @NixOS/postgres
> +/nixos/modules/services/databases/postgresql.md @NixOS/postgres
> +/nixos/modules/services/databases/postgresql.nix @NixOS/postgres
> +/nixos/tests/postgresql.nix @NixOS/postgres

Perhaps we want to move all postgresql-related tests into `nixos/tests/postgresql`? That way, we could also add the subtree here.
