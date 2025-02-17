From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Mon, 17 Feb 2025 21:32:06 +0000
Message-ID: <369312.c2664107575@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2664107575
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link github:NixOS/nixpkgs/pull/369312/merge#multipass -L
...
multipassd> CMake Error at /nix/store/wjb1rq9xgxzq6n1b7pbrbsk5lrdn9qc7-cmake-3.31.3/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
multipassd>   Could NOT find Utf8Proc (missing: UTF8PROC_LIBRARY UTF8PROC_INCLUDE_DIR)
```
