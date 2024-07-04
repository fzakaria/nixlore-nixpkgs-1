From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Thu, 04 Jul 2024 12:08:44 +0000
Message-ID: <320941.c2208806592@nixpkgs.nixlore.dev>
In-Reply-To: <320941@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#issuecomment-2208806592
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that `lib/node_modules/pyright/dist/typeshed-fallback/` in pyright and in basedpyright don't have the same content:
```sh
$ ls /nix/store/jzrcm31nlc1q026cnxd8767z6mgbhyqj-basedpyright-1.13.1/lib/node_modules/basedpyright/dist/typeshed-fallback/
# gives 
stubs/

$ ls /nix/store/pp86cmdgfgs522il2yb42q0v5vay3hxc-pyright-1.1.369/lib/node_modules/pyright/dist/typeshed-fallback/
# gives

commit.txt  LICENSE  README.md  stdlib/  stubs/
```
