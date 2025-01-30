From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 10:20:54 +0000
Message-ID: <377938.rc1935359094@nixpkgs.nixlore.dev>
In-Reply-To: <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1935359094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  stdenv,

nit, seems like `stdenv` is unused.

```suggestion
```
