From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pglast: 7.2 -> 7.3
Date: Thu, 12 Dec 2024 21:46:04 +0000
Message-ID: <361982.c2540076038@nixpkgs.nixlore.dev>
In-Reply-To: <361982@nixpkgs.nixlore.dev>
References: <361982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361982#issuecomment-2540076038
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
compiling src/pg_query.c
compiling src/pg_query_deparse.c
compiling src/pg_query_fingerprint.c
compiling src/pg_query_json_plpgsql.c
In file included from src/pg_query_json_plpgsql.c:2:
In file included from src/pg_query_json_plpgsql.h:5:
In file included from ./src/postgres/include/plpgsql.h:21:
In file included from ./src/postgres/include/commands/trigger.h:16:
In file included from ./src/postgres/include/access/tableam.h:24:
In file included from ./src/postgres/include/storage/read_stream.h:17:
In file included from ./src/postgres/include/storage/bufmgr.h:17:
./src/postgres/include/port/pg_iovec.h:54:10: error: call to undeclared function 'preadv'; ISO C99 and later do not support implicit function declarations [-Wi>
                return preadv(fd, iov, iovcnt, offset);
                       ^
./src/postgres/include/port/pg_iovec.h:93:10: error: call to undeclared function 'pwritev'; ISO C99 and later do not support implicit function declarations [-W>
                return pwritev(fd, iov, iovcnt, offset);
                       ^
2 errors generated.
```
