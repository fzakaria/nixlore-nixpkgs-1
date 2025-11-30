From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 6.10.0
Date: Sun, 30 Nov 2025 02:14:29 +0000
Message-ID: <420022.c3592112631@nixpkgs.nixlore.dev>
In-Reply-To: <420022@nixpkgs.nixlore.dev>
References: <420022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420022#issuecomment-3592112631
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing to build for me:
```
error: Cannot build '/nix/store/irhq17k4is8y6bg3jbbsvf7baqj9ig1l-zcash-6.2.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/kmgicw2vcz9cf1hlazpvhp50hhb12yvn-zcash-6.2.0
       Last 25 log lines:
       > make[3]: *** [Makefile:9353: zcashd-bitcoind.o] Error 1
       > make[3]: *** [Makefile:6021: libbitcoin_server_a-httpserver.o] Error 1
       > error: unknown warning option '-Wfixed-enum-extension'; did you mean '-Wbit-int-extension'? [-Werror,-Wunknown-warning-option]
       > make[3]: *** [Makefile:6035: libbitcoin_server_a-init.o] Error 1
       > error: unknown warning option '-Wfixed-enum-extension'; did you mean '-Wbit-int-extension'? [-Werror,-Wunknown-warning-option]
       > make[3]: *** [Makefile:5853: libbitcoin_server_a-sendalert.o] Error 1
       > make[3]: *** [Makefile:5979: libbitcoin_server_a-deprecation.o] Error 1
       > make[3]: *** [Makefile:5993: libbitcoin_server_a-experimental_features.o] Error 1
       > make[3]: *** [Makefile:6077: libbitcoin_server_a-merkleblock.o] Error 1
       > make[3]: *** [Makefile:6007: libbitcoin_server_a-httprpc.o] Error 1
       > make[3]: *** [Makefile:6049: libbitcoin_server_a-dbwrapper.o] Error 1
       > make[3]: *** [Makefile:5881: libbitcoin_server_a-addrdb.o] Error 1
       > make[3]: *** [Makefile:5923: libbitcoin_server_a-asyncrpcqueue.o] Error 1
       > make[3]: *** [Makefile:6119: libbitcoin_server_a-net.o] Error 1
       > make[3]: *** [Makefile:6091: libbitcoin_server_a-metrics.o] Error 1
       > error: error: unknown warning option '-Wfixed-enum-extension'; did you mean '-Wbit-int-extension'? [-Werror,-Wunknown-warning-option]unknown warning option '-Wfixed-enum-extension'; did you mean '-Wbit-int-extension'? [-Werror,-Wunknown-warning-option]
       >
       > make[3]: *** [Makefile:6161: libbitcoin_server_a-pow.o] Error 1
       > make[3]: *** [Makefile:6175: libbitcoin_server_a-rest.o] Error 1
       > make[3]: Leaving directory '/build/source/src'
       > make[2]: *** [Makefile:9431: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:2982: all] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:652: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/irhq17k4is8y6bg3jbbsvf7baqj9ig1l-zcash-6.2.0.drv
error: Cannot build '/nix/store/16k4pxm76fyxd4za35h49wq07b3lbhzb-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fv32jdsqlshy8q4r0ijw0lky2r13b7fx-review-shell
```
