From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 12:22:51 +0000
Message-ID: <377938.rc1935522503@nixpkgs.nixlore.dev>
In-Reply-To: <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1935522503
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildPostgresqlExtension (finalAttrs: {
> +  pname = "pgddl";
> +  version = "0.29";
> +
> +  src = fetchFromGitHub {
> +    owner = "lacanoid";
> +    repo = "pgddl";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
