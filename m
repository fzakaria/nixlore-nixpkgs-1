From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add docs about procedural languages
Date: Tue, 25 Mar 2025 12:57:49 +0000
Message-ID: <392399.rc2012036871@nixpkgs.nixlore.dev>
In-Reply-To: <392399.patch.0bc099abd698@nixpkgs.nixlore.dev>
References: <392399@nixpkgs.nixlore.dev> <392399.patch.0bc099abd698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392399#discussion_r2012036871
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -328,10 +327,41 @@ self: super: {
> [...]
> +- `plr` by exposing `rPackages`
> +- `pltcl` by exposing `tclPackages`
> +
>  ## JIT (Just-In-Time compilation) {#module-services-postgres-jit}
>  
>  [JIT](https://www.postgresql.org/docs/current/jit-reason.html)-support in the PostgreSQL package
> -is disabled by default because of the ~300MiB closure-size increase from the LLVM dependency. It
> +is disabled by default because of the ~600MiB closure-size increase from the LLVM dependency. It

I wonder if my measurement was plain wrong or if the bloat got worse :thinking:
