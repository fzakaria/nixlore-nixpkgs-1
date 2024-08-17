From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvm-libs: 22.8.0 -> 22.10.0
Date: Sat, 17 Aug 2024 11:17:44 +0000
Message-ID: <335328.c2294830427@nixpkgs.nixlore.dev>
In-Reply-To: <335328@nixpkgs.nixlore.dev>
References: <335328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335328#issuecomment-2294830427
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335328` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pg-gvm

  2 packages built:

- gvm-libs
- openvas-scanner
```text
error: builder for '/nix/store/kz3bw4yjz89anxjmj5zlx5ws8nym52d0-pg-gvm-22.6.5.drv' failed with exit code 1;
       last 10 log lines:
       > -- Checking for module 'glib-2.0>=2.42'
       > --   Found glib-2.0, version 2.80.4
       > -- Checking for module 'libgvm_base>=22.6'
       > --   Found libgvm_base, version 22.10.0
       > -- Could NOT find Git (missing: GIT_EXECUTABLE)
       > CMake Error at CMakeLists.txt:101 (message):
       >   Could not find pg_config
```
