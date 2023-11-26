From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 17:42:04 +0000
Message-ID: <270173.c1826844779@nixpkgs.nixlore.dev>
In-Reply-To: <270173@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#issuecomment-1826844779
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added `opencv` to `buildInputs` I get this

```
-- Found opencv and potrace library. Building osm2pgsql-gen.
```

and 

```
make install-gen install
```
works. Great thanks @sikmir
