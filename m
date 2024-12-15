From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cratedb: init at 5.9.5
Date: Sun, 15 Dec 2024 20:55:55 +0000
Message-ID: <359693.rc1885859393@nixpkgs.nixlore.dev>
In-Reply-To: <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev> <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693#discussion_r1885859393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  pname = "cratedb";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "crate";
> +    repo = "crate";
> +    tag = version;
> +    hash = "sha256-k+b11pU6ct1s6FEKW3j8kNl+3hYTb+SutcjBI6VKI5s=";

```suggestion
    hash = "sha256-T72Cy/jU8l68Res85bcZysRB81IqUF4eqgRxW7TJ+6Q=";
```
