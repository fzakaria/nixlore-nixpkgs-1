From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.27 -> 1.1.29
Date: Wed, 02 Oct 2024 09:43:03 +0000
Message-ID: <343120.c2388096956@nixpkgs.nixlore.dev>
In-Reply-To: <343120@nixpkgs.nixlore.dev>
References: <343120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343120#issuecomment-2388096956
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting

```
dyld[55972]: Symbol not found: _ubrk_clone
  Referenced from: /nix/store/1hn8dddmy3l99x502d0fqz901gfk74px-bun-1.1.29/bin/bun
  Expected in: /usr/lib/libicucore.A.dylib
/nix/store/khdyzjph6755ldcld7a4v8fxc5aw3s41-init-bun.sh: line 3: 55972 Abort trap: 6           /nix/store/1hn8dddmy3l99x502d0fqz901gfk74px-bun-1.1.29/bin/bun install --yarn
```
