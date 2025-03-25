From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: include extensions in postgresql upgrade script
Date: Tue, 25 Mar 2025 13:36:19 +0000
Message-ID: <392831.rc2012122647@nixpkgs.nixlore.dev>
In-Reply-To: <392831.rc2012059137@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev> <392831.rc2012059137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831#discussion_r2012122647
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -207,15 +207,15 @@ For an upgrade, a script like this can be used to simplify the process:
>        export NEWBIN="${newPostgres}/bin"

`newPostgres` is defined as this further up:

```
      newPostgres = pkgs.postgresql_13.withPackages (pp: [
        # pp.plv8
]);
```

You'd put the extensions here, right?
