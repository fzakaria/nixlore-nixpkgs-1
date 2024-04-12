From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: 2.6-1 -> 2.7-1
Date: Fri, 12 Apr 2024 13:15:33 +0000
Message-ID: <303608.c2051742870@nixpkgs.nixlore.dev>
In-Reply-To: <303608@nixpkgs.nixlore.dev>
References: <303608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303608#issuecomment-2051742870
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures on darwin are not regressions introduced by this update:
```
   Compiling toml-edit-lua v0.1.5 (/private/tmp/nix-build-lua5.1-toml-edit-0.1.5-1.drv-0/toml-edit.lua-34f072d)
error: linking with `/nix/store/s7lwib0lr80bqq0k43vd1ihr63yc6yql-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
```
They fail the same way on `master`.
