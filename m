From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Thu, 07 Mar 2024 21:53:19 +0000
Message-ID: <289190.c1984566005@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-1984566005
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dyld[71479]: Library not loaded: /lib/libpython3.13.dylib
  Referenced from: <49A2F269-84BC-380C-9CCD-A0BB4F45CD7F> /nix/store/jvq224fk3rmyf8mknwnlgvkdh9s28bz4-python3-3.13.0a4/bin/python3.13
  Reason: tried: '/lib/libpython3.13.dylib' (no such file), '/usr/local/lib/libpython3.13.dylib' (no such file), '/usr/lib/libpython3.13.dylib' (no such file, not in dyld cache)
/nix/store/zf8hff9bnlfix7l7gjsnv3jc22lxzzxx-stdenv-darwin/setup: line 176: 71478 Broken pipe: 13         find $out -name "*.py"
     71479 Abort trap: 6           | $out/bin/python -m compileall -q -f -x "lib2to3" -i -
