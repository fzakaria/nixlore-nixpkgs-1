From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: fix missing include
Date: Wed, 04 Jun 2025 16:41:45 +0000
Message-ID: <413829.c2940703813@nixpkgs.nixlore.dev>
In-Reply-To: <413829@nixpkgs.nixlore.dev>
References: <413829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413829#issuecomment-2940703813
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413829`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15444114391

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- bitcoin-knots
- bitcoind-knots
- elementsd-simplicity

  :white_check_mark: 34 packages built:

- aerc
- dante
- elements
- elementsd
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- miniupnpc
- openomf
- particl-core
- pshs
- qodem
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor

---

Error logs: `x86_64-darwin`

bitcoin-knots
<pre>2025-06-04T15:20:49.883059Z [test] [validationinterface.cpp:187] [UpdatedBlockTip] [validation] Enqueuing UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T15:20:49.883088Z [test] [validationinterface.cpp:192] [ActiveTipChange] [validation] ActiveTipChange: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T15:20:49.883151Z [scheduler] [validationinterface.cpp:222] [operator()] [validation] BlockConnected: block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T15:20:49.883175Z [scheduler] [validationinterface.cpp:187] [operator()] [validation] UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T15:20:49.883472Z [test] [banman.cpp:42] [LoadBanlist] Recreating the banlist database
2025-06-04T15:20:49.883768Z [test] [banman.cpp:69] [DumpBanlist] [net] Flushed 0 banned node addresses/subnets to disk  0ms
2025-06-04T15:20:49.883790Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T15:20:49.883807Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T15:20:49.883915Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T15:20:49.883937Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T15:20:49.884428Z [test] [net.cpp:3831] [CNode] [net] Added connection to 127.0.0.1:8333 peer=1
2025-06-04T15:20:49.884474Z [test] [net.cpp:417] [ConnectNode] [net] trying v2 connection localhost lastseen=0.0hrs
make[3]: *** [Makefile:23200: test/net_peer_connection_tests.cpp.test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[2]: *** [Makefile:21066: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[1]: *** [Makefile:20738: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make: *** [Makefile:820: check-recursive] Error 1</pre>

bitcoind-knots
<pre>2025-06-04T15:06:01.305805Z [scheduler] [validationinterface.cpp:222] [operator()] [validation] BlockConnected: block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T15:06:01.305893Z [test] [validationinterface.cpp:187] [UpdatedBlockTip] [validation] Enqueuing UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T15:06:01.305941Z [scheduler] [validationinterface.cpp:187] [operator()] [validation] UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T15:06:01.305994Z [test] [validationinterface.cpp:192] [ActiveTipChange] [validation] ActiveTipChange: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T15:06:01.306449Z [test] [banman.cpp:42] [LoadBanlist] Recreating the banlist database
2025-06-04T15:06:01.306712Z [test] [banman.cpp:69] [DumpBanlist] [net] Flushed 0 banned node addresses/subnets to disk  0ms
2025-06-04T15:06:01.306733Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T15:06:01.306751Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T15:06:01.306791Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T15:06:01.306802Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T15:06:01.307510Z [test] [net.cpp:3831] [CNode] [net] Added connection to 127.0.0.1:8333 peer=1
2025-06-04T15:06:01.307572Z [test] [net.cpp:417] [ConnectNode] [net] trying v2 connection localhost lastseen=0.0hrs
make[3]: *** [Makefile:23200: test/net_peer_connection_tests.cpp.test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[2]: *** [Makefile:21066: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[1]: *** [Makefile:20738: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make: *** [Makefile:820: check-recursive] Error 1</pre>

elementsd-simplicity
<pre>      |                                                          copy_options
include/boost/filesystem/operations.hpp:44:12: note: 'copy_options' declared here
   44 | enum class copy_options : unsigned int
      |            ^
wallet/bdb.cpp:627:71: error: no member named 'overwrite_if_exists' in 'boost::filesystem::copy_options'; did you mean 'overwrite_existing'?
  627 |                     fs::copy_file(pathSrc, pathDest, fs::copy_option::overwrite_if_exists);
      |                                                      ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
      |                                                                       overwrite_existing
include/boost/filesystem/operations.hpp:50:5: note: 'overwrite_existing' declared here
   50 |     overwrite_existing = 1u << 1u,      // Overwrite existing file
      |     ^
2 errors generated.
make[2]: *** [Makefile:12877: wallet/libbitcoin_wallet_a-bdb.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
1 warning generated.
make[2]: Leaving directory '/private/tmp/nix-build-elementsd-unstable-2023-04-18.drv-0/source/src'
make[1]: *** [Makefile:18957: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-elementsd-unstable-2023-04-18.drv-0/source/src'
make: *** [Makefile:833: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- bitcoin-knots
- bitcoind-knots
- elementsd-simplicity

  :white_check_mark: 34 packages built:

- aerc
- dante
- elements
- elementsd
- groestlcoin
- groestlcoind
- hydrus
- hydrus.doc
- i2pd
- libtransmission_3
- libtransmission_3.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- miniupnpc
- openomf
- particl-core
- pshs
- qodem
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)
- transmission_4
- transmission_4-gtk
- transmission_4-gtk.apparmor
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt.apparmor (transmission_4-qt5.apparmor)
- transmission_4-qt6
- transmission_4-qt6.apparmor
- transmission_4.apparmor

---

Error logs: `aarch64-darwin`

bitcoin-knots
<pre>2025-06-04T14:48:12.250569Z [test] [validationinterface.cpp:187] [UpdatedBlockTip] [validation] Enqueuing UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T14:48:12.250580Z [test] [validationinterface.cpp:192] [ActiveTipChange] [validation] ActiveTipChange: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T14:48:12.250591Z [scheduler] [validationinterface.cpp:222] [operator()] [validation] BlockConnected: block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T14:48:12.250609Z [scheduler] [validationinterface.cpp:187] [operator()] [validation] UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T14:48:12.250817Z [test] [banman.cpp:42] [LoadBanlist] Recreating the banlist database
2025-06-04T14:48:12.251024Z [test] [banman.cpp:69] [DumpBanlist] [net] Flushed 0 banned node addresses/subnets to disk  0ms
2025-06-04T14:48:12.251035Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T14:48:12.251042Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T14:48:12.251060Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T14:48:12.251064Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T14:48:12.251525Z [test] [net.cpp:3831] [CNode] [net] Added connection to 127.0.0.1:8333 peer=1
2025-06-04T14:48:12.251680Z [test] [net.cpp:417] [ConnectNode] [net] trying v2 connection localhost lastseen=0.0hrs
make[3]: *** [Makefile:23200: test/net_peer_connection_tests.cpp.test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[2]: *** [Makefile:21066: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[1]: *** [Makefile:20738: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bitcoin-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make: *** [Makefile:820: check-recursive] Error 1</pre>

bitcoind-knots
<pre>2025-06-04T14:37:34.401081Z [scheduler] [validationinterface.cpp:222] [operator()] [validation] BlockConnected: block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T14:37:34.401092Z [test] [validationinterface.cpp:187] [UpdatedBlockTip] [validation] Enqueuing UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T14:37:34.401100Z [scheduler] [validationinterface.cpp:187] [operator()] [validation] UpdatedBlockTip: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f fork block hash=null (in IBD=true)
2025-06-04T14:37:34.401113Z [test] [validationinterface.cpp:192] [ActiveTipChange] [validation] ActiveTipChange: new block hash=000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f block height=0
2025-06-04T14:37:34.401330Z [test] [banman.cpp:42] [LoadBanlist] Recreating the banlist database
2025-06-04T14:37:34.401595Z [test] [banman.cpp:69] [DumpBanlist] [net] Flushed 0 banned node addresses/subnets to disk  0ms
2025-06-04T14:37:34.401607Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T14:37:34.401621Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T14:37:34.401647Z [test] [net.cpp:2384] [SetTryNewOutboundPeer] [net] setting try another outbound peer=false
2025-06-04T14:37:34.401652Z [test] [net.cpp:3167] [SetNetworkActive] SetNetworkActive: true
2025-06-04T14:37:34.411689Z [test] [net.cpp:3831] [CNode] [net] Added connection to 127.0.0.1:8333 peer=1
2025-06-04T14:37:34.411761Z [test] [net.cpp:417] [ConnectNode] [net] trying v2 connection localhost lastseen=0.0hrs
make[3]: *** [Makefile:23200: test/net_peer_connection_tests.cpp.test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[2]: *** [Makefile:21066: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make[1]: *** [Makefile:20738: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bitcoind-knots-28.1.knots20250305.drv-0/bitcoin-28.1.knots20250305/src'
make: *** [Makefile:820: check-recursive] Error 1</pre>

elementsd-simplicity
<pre>      |                                                          copy_options
include/boost/filesystem/operations.hpp:44:12: note: 'copy_options' declared here
   44 | enum class copy_options : unsigned int
      |            ^
wallet/bdb.cpp:627:71: error: no member named 'overwrite_if_exists' in 'boost::filesystem::copy_options'; did you mean 'overwrite_existing'?
  627 |                     fs::copy_file(pathSrc, pathDest, fs::copy_option::overwrite_if_exists);
      |                                                      ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
      |                                                                       overwrite_existing
include/boost/filesystem/operations.hpp:50:5: note: 'overwrite_existing' declared here
   50 |     overwrite_existing = 1u << 1u,      // Overwrite existing file
      |     ^
2 errors generated.
make[2]: *** [Makefile:12877: wallet/libbitcoin_wallet_a-bdb.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
1 warning generated.
make[2]: Leaving directory '/private/tmp/nix-build-elementsd-unstable-2023-04-18.drv-0/source/src'
make[1]: *** [Makefile:18957: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-elementsd-unstable-2023-04-18.drv-0/source/src'
make: *** [Makefile:833: all-recursive] Error 1</pre>
