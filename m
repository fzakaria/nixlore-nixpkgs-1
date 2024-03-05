From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Tue, 05 Mar 2024 17:33:39 +0000
Message-ID: <287632.rc1513228847@nixpkgs.nixlore.dev>
In-Reply-To: <287632.patch.d10d53042a0c@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev> <287632.patch.d10d53042a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1513228847
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = {
> +      pgvecto-rs = nixosTests.pgvecto-rs;
> +    };
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook

Clang version isn't locked here like the other PR does.
