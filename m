From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Fri, 16 May 2025 20:16:43 +0000
Message-ID: <404027.rc2093628116@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2093628116
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,122 @@
> [...]
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "omnigres";
> +  version = "${pgVersion}-2025.05.09-${builtins.substring 0 5 rev}";
> +
> +  src = fetchFromGitHub {
> +    owner = "omnigres";
> +    repo = "omnigres";
> +    rev = rev;

```suggestion
    rev = "00dccfb85c613f9986e0e891432b066cafb60c93";
```
