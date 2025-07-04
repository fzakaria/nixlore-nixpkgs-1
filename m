From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bobgen: init at 0.42.0
Date: Fri, 04 Jul 2025 04:59:52 +0000
Message-ID: <420450.rc2184404872@nixpkgs.nixlore.dev>
In-Reply-To: <420450.patch.44ec67a335e1@nixpkgs.nixlore.dev>
References: <420450@nixpkgs.nixlore.dev> <420450.patch.44ec67a335e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420450#discussion_r2184404872
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobgen/package.nix b/pkgs/by-name/bo/bobgen/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "gen/bobgen-mysql"
> +    "gen/bobgen-sqlite"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generates an ORM for Go based on a database schema";

```suggestion
    description = "SQL query builder and ORM/Factory generator for Go";
```
