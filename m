From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Mon, 23 Sep 2024 07:44:05 +0000
Message-ID: <341421.rc1770907558@nixpkgs.nixlore.dev>
In-Reply-To: <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1770907558
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,35 @@
> +# The real pg_config needs to be in the same path as the "postgres" binary

How come there's no shebang here? (Just browsing by as this is blocking my VERY (not) important desktop upgrades where I'm not even using TimeScale yet 😄 )
