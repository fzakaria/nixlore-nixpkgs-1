From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Wed, 25 Oct 2023 08:48:57 +0000
Message-ID: <262224.rc1371387682@nixpkgs.nixlore.dev>
In-Reply-To: <262224.rc1370936767@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.rc1370936767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1371387682
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.tests.tsja = nixosTests.tsja;
> +
> +  meta = with lib; {
> +    description = "PostgreSQL extension implementing Japanese text search";
> +    homepage = "https://www.amris.jp/tsja/index.html";
> +    maintainers = with maintainers; [ chayleaf ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;

thanks for catching this!
