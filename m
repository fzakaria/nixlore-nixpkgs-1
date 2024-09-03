From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:12:40 +0000
Message-ID: <339195.rc1741799960@nixpkgs.nixlore.dev>
In-Reply-To: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1741799960
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -155,7 +156,50 @@ in
> [...]
> +                      [ ICU_RULES [=] icu_rules ]
> +                      [ LOCALE_PROVIDER [=] locale_provider ]
> +                      [ COLLATION_VERSION = collation_version ]
> +                      [ TABLESPACE [=] tablespace_name ]
> +                      [ ALLOW_CONNECTIONS [=] allowconn ]
> +                      [ CONNECTION LIMIT [=] connlimit ]
> +                      [ IS_TEMPLATE [=] istemplate ]
> +                      [ OID [=] oid ]

Just link to the upstream documentation rather than duplicate part of it into NixOS.

```suggestion
                See [PostreSQL's documentation](https://www.postgresql.org/docs/current/sql-createdatabase.html).
```
