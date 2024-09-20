From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Fri, 20 Sep 2024 17:25:21 +0000
Message-ID: <341014.rc1768953169@nixpkgs.nixlore.dev>
In-Reply-To: <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1768953169
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "A semantic version data type for PostgreSQL";
> +    homepage = "https://github.com/theory/pg-semver";
> +    changelog = "https://github.com/theory/pg-semver/blob/main/Changes";
> +    maintainers = with maintainers; [ grgi ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;
> +    broken = versionOlder postgresql.version "9";

```suggestion
```

Since we don't have any version before 12 in nixpkgs anymore, we dont' need that.
