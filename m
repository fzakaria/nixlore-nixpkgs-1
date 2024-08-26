From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbox-services: init at 0.6.0
Date: Mon, 26 Aug 2024 10:53:36 +0000
Message-ID: <335821.c2309922337@nixpkgs.nixlore.dev>
In-Reply-To: <335821@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821#issuecomment-2309922337
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try setting SQLX_OFFLINE=true according to https://github.com/launchbadge/sqlx/blob/main/sqlx-
cli/README.md#force-building-in-offline-mode ?

Setting this variable resulted in little change of error message:

```
error: `SQLX_OFFLINE=true` but there is no cached data for this query, run `cargo sqlx prepare` to update the query cache or unset `SQLX_OFFLINE`
   --> /build/bbox-services-0.6.1-vendor.tar.gz/mbtiles/src/mbtiles.rs:135:21
```
.
