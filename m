From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pg_graphql - PostgreSQL Extension
Date: Fri, 02 Feb 2024 18:52:38 +0000
Message-ID: <285874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285874
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

GraphQL extension for PostgreSql

Does not appear to be on the current list of extensions found [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/databases/postgresql.md#opt-services.postgresql.enable).

There appears to be a repository [nix-postgres](https://github.com/supabase/nix-postgres/tree/main/ext) that has a nix file related  to this extension but the repository with the nix file is labeled experimental. Experimental looks be referring to some other tooling in that repo rather than the extension itself as the [actual repository for the extension](https://github.com/supabase/pg_graphql) is **not** marked experimental.

**Metadata**

* homepage URL: https://supabase.com/docs/guides/database/extensions/pg_graphql
* source URL: https://github.com/supabase/pg_graphql
* license: bsd
* platforms: darwin, linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285874
