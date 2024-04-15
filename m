From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.15.0 -> 3.19.2
Date: Mon, 15 Apr 2024 05:47:16 +0000
Message-ID: <302629.c2055401994@nixpkgs.nixlore.dev>
In-Reply-To: <302629@nixpkgs.nixlore.dev>
References: <302629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302629#issuecomment-2055401994
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/yb727vzx80sc457b4h016d0ww53kkspb-goose-3.19.2.drv' failed with exit code 1;
       last 10 log lines:
       > 2024/04/15 05:32:58 OK   00003_comments_table.sql (10.65ms)
       > 2024/04/15 05:32:58 OK   00002_posts_table.sql (52.94ms)
       > 2024/04/15 05:32:58 OK   00001_users_table.sql (11.82ms)
       > 2024/04/15 05:32:58 Created new file: /build/TestEmbeddedMigrationscreate_uses_os_fs517639883/001/20240415053258_test.sql
       > 2024/04/15 05:32:58 RENAMED 20240415053258_test.sql => 00001_test.sql
       > --- FAIL: TestLockModeAdvisorySession (0.00s)
       >     provider_run_test.go:941: unexpected error: failed to create docker container: dial unix /var/run/docker.sock: connect: no such file or directory
       > FAIL
       > FAIL       github.com/pressly/goose/v3     32.478s
       > FAIL
       For full logs, run 'nix log /nix/store/yb727vzx80sc457b4h016d0ww53kkspb-goose-3.19.2.drv'.
```

Getting this error when trying to build. why is it trying to create a docker container?
