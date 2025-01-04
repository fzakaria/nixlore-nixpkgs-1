From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: 1.25.2 -> 1.25.2-unstable-2024-12-30
Date: Sat, 04 Jan 2025 11:27:10 +0000
Message-ID: <370826.c2571260389@nixpkgs.nixlore.dev>
In-Reply-To: <370826@nixpkgs.nixlore.dev>
References: <370826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370826#issuecomment-2571260389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
E               sqlite3.OperationalError: dlopen(/private/tmp/nix-build-harlequin-1.25.2-unstable-2024-12-30.drv-0/source/tests/data/adapter_tests/sqlite/extensions/hello0.dylib, 0x000A): tried: '/private/tmp/nix-build-harlequin-1.25.2-unstable-2024-12-30.drv-0/source/tests/data/adapter_tests/sqlite/extensions/hello0.dylib' (mach-o file, but is an incompatible architecture (have 'x86_64', need 'arm64e' or 'arm64'))

/nix/store/9ch9rqvnhspglv9krbyvscnd1wdw4yqc-harlequin-1.25.2-unstable-2024-12-30/lib/python3.12/site-packages/harlequin_sqlite/adapter.py:397: OperationalError
```
