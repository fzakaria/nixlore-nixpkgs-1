From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Thu, 27 Mar 2025 11:38:13 +0000
Message-ID: <393689.rc2016330274@nixpkgs.nixlore.dev>
In-Reply-To: <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev> <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#discussion_r2016330274
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +          SELECT check_euclidean_distance();
> +        '';
> +    };
> +
> +    meta = {
> +      homepage = "https://github.com/timescale/pgvectorscale";
> +      maintainers = lib.teams.flyingcircus.members;
> +      description = "A complement to pgvector for high performance, cost efficient vector search on large workloads";

```suggestion
      description = "Complement to pgvector for high performance, cost efficient vector search on large workloads";
```

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
