From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Thu, 14 Nov 2024 19:19:53 +0000
Message-ID: <350353.rc1842772792@nixpkgs.nixlore.dev>
In-Reply-To: <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1842772792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "sqlite_fdw";
> +    rev = "v2.4.0";
> +    hash = "sha256-u51rcKUH2nZyZbI2g3crzHt5jiacbTq4xmfP3JgqnnM=";
> +  };
> +
> +  buildInputs = [
> +    sqlite
> +    postgresql

```suggestion
```

This is now added automatically by `buildPostgresqlExtension`.
