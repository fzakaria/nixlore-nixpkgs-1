From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:35:31 +0000
Message-ID: <339195.rc1741830515@nixpkgs.nixlore.dev>
In-Reply-To: <339195.rc1741799960@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.rc1741799960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1741830515
X-GitHub-Login: luochen1990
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

I just want someone who trying to search these keywords can find this option.    But maybe you are right, I'll remove them.
