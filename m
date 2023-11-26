From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 17:38:09 +0000
Message-ID: <270173.c1826843971@nixpkgs.nixlore.dev>
In-Reply-To: <270173@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#issuecomment-1826843971
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess `opencv` not found (instead of `cimg`), so no osm2pgsql-gen binary, no install-gen target.

Yes ! you are right.

```
-- Did not find opencv and/or potrace library. Not building osm2pgsql-gen.
```
