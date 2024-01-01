From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Mon, 01 Jan 2024 22:16:37 +0000
Message-ID: <275614.rc1439091638@nixpkgs.nixlore.dev>
In-Reply-To: <275614.rc1439038961@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.rc1439038961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1439091638
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27154,6 +27154,8 @@ with pkgs;
>  
>    postgresqlTestHook = callPackage ../build-support/setup-hooks/postgresql-test-hook { };
>  
> +  postgrest = haskell.lib.compose.justStaticExecutables haskellPackages.postgrest;

I *think* I understand the difference. Done.
