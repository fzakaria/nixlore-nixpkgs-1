From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 23:30:38 +0000
Message-ID: <281192.rc1516979868@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1516877303@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1516877303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516979868
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = {
> +      pgvecto-rs = nixosTests.pgvecto-rs;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;

I'll update the comment with the issue link for pgrx since it's more relevant, thanks!
