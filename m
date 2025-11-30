From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 6.10.0
Date: Sun, 30 Nov 2025 01:59:52 +0000
Message-ID: <420022.c3592104462@nixpkgs.nixlore.dev>
In-Reply-To: <420022@nixpkgs.nixlore.dev>
References: <420022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420022#issuecomment-3592104462
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420022`
Commit: `c8fe5ce7ebb6c55db3fff42d8b137e738f49ec5e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zcash

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

zcash
<pre>make[3]: *** [Makefile:5853: libbitcoin_server_a-sendalert.o] Error 1
make[3]: *** [Makefile:5979: libbitcoin_server_a-deprecation.o] Error 1
make[3]: *** [Makefile:5993: libbitcoin_server_a-experimental_features.o] Error 1
make[3]: *** [Makefile:6077: libbitcoin_server_a-merkleblock.o] Error 1
make[3]: *** [Makefile:6007: libbitcoin_server_a-httprpc.o] Error 1
make[3]: *** [Makefile:6049: libbitcoin_server_a-dbwrapper.o] Error 1
make[3]: *** [Makefile:5881: libbitcoin_server_a-addrdb.o] Error 1
make[3]: *** [Makefile:5923: libbitcoin_server_a-asyncrpcqueue.o] Error 1
make[3]: *** [Makefile:6119: libbitcoin_server_a-net.o] Error 1
make[3]: *** [Makefile:6091: libbitcoin_server_a-metrics.o] Error 1
error: error: unknown warning option &#x27;-Wfixed-enum-extension&#x27;; did you mean &#x27;-Wbit-int-extension&#x27;? [-Werror,-Wunknown-warning-option]unknown warning option &#x27;-Wfixed-enum-extension&#x27;; did you mean &#x27;-Wbit-int-extension&#x27;? [-Werror,-Wunknown-warning-option]

make[3]: *** [Makefile:6161: libbitcoin_server_a-pow.o] Error 1
make[3]: *** [Makefile:6175: libbitcoin_server_a-rest.o] Error 1
make[3]: Leaving directory &#x27;/build/source/src&#x27;
make[2]: *** [Makefile:9431: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:2982: all] Error 2
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:652: all-recursive] Error 1</pre>
