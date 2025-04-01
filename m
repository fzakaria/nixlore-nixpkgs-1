From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 09:27:27 +0000
Message-ID: <394954.rc2022495431@nixpkgs.nixlore.dev>
In-Reply-To: <394954.patch.e9dfc5bfb52d@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.patch.e9dfc5bfb52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2022495431
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    aiohttp
> +    azure-core
> +    azure-storage-blob
> +    fixtures
> +    libcloud
> +    postgresql
> +    postgresqlTestHook
> +    psycopg.optional-dependencies.pool

This is a list, no? You should `++` it at the end of `nativeCheckInputs`.
