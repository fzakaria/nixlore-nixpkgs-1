From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:33:14 +0000
Message-ID: <353158.c2453041437@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453041437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.md#versioning-and-end-of-life-module-services-postgres-versioning, where we have this:

> Thus:
> - In September/October the new major version will be released and added to nixos-unstable.
> - In November the last minor version for the oldest major will be released.
> - Both the current stable .05 release and **nixos-unstable should be updated to the latest minor**.
> - In November, **before branch-off for the .11 release, the EOL-ed major will be removed from nixos-unstable**.

Of course.. this only works when the last minor release actually comes in before branch-off :see_no_evil: 

Looking at the last release dates for postgresql at https://www.postgresql.org/support/versioning/ it would seem that the next set of minor releases should be released within a week or so.

Since the branch-off is scheduled for the 14th of November, we should wait until the 12th/13th to hopefully get the last minor release merged first - then we can remove v12 right after.
