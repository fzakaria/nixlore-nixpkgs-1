From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Mon, 23 Oct 2023 12:53:47 +0000
Message-ID: <262224.c1775129498@nixpkgs.nixlore.dev>
In-Reply-To: <262224@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#issuecomment-1775129498
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To test:
>
>     1. Add it to `services.postgresql.extraPlugins`
>
>     2. Run `psql <db name> < /run/current-system/sw/share/postgresql/extension/libtsja_dbinit.sql`
>
>     3. Open the repl and try parsing something: `SELECT * FROM ts_debug('japanese', 'PostgreSQLで日本語のテキスト検索ができます。');`

Could this be added as a passthru test?
