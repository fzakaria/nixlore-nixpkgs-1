From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 18 Jul 2024 20:01:15 +0000
Message-ID: <326637.c2237463999@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2237463999
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresql` is also affected by 25bc618215a72f681678bf58300f72b1a6f920c4 `libxml2: 2.12.7 → 2.13.2` in `staging`:

```
$ nix build --no-link -f. -L postgresql
...
postgresql>      xml                          ... FAILED      179 ms
...
postgresql> make: *** [GNUmakefile:69: check] Error 2
error: builder for '/nix/store/gvx4dp3zzq14ra5cxkfr0bh6j8jaaqax-postgresql-15.7.drv' failed with exit code 2;
```
