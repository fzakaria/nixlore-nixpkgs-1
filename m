From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Wed, 04 Mar 2026 02:19:19 +0000
Message-ID: <418146.rc2881440568@nixpkgs.nixlore.dev>
In-Reply-To: <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev> <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#discussion_r2881440568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -90,6 +90,22 @@ in
> [...]
> +          description = ''
> +            Whether to enable (experimental) dumpless upgrade of the search index.
> +            Allows upgrading Meilisearch without manually dumping and importing
> +            the database.
> +            {option}`services.meilisearch.settings.experimental_dumpless_upgrade`
> +            overrides this option if set explicitly.
> +
> +            More information at https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade

```suggestion
            More information at <https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade>.
```
