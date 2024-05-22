From: "jiricmi" <jiricmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connect Monero wallet with Trezor safe 3
Date: Wed, 22 May 2024 15:07:06 +0000
Message-ID: <313470.c2125039310@nixpkgs.nixlore.dev>
In-Reply-To: <313470@nixpkgs.nixlore.dev>
References: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470#issuecomment-2125039310
X-GitHub-Login: jiricmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
2024-05-22 10:17:29.515	   7f99187cee40	INFO	logging	contrib/epee/src/mlog.cpp:273	New log categories: *:WARNING,net:FATAL,net.http:FATAL,net.ssl:FATAL,net.p2p:FATAL,net.cn:FATAL,daemon.rpc:FATAL,global:INFO,verify:FATAL,serialization:FATAL,daemon.rpc.payment:ERROR,stacktrace:INFO,logging:INFO,msgwriter:INFO
2024-05-22 10:17:29.515	   7f99187cee40	WARNING	frontend	src/wallet/api/wallet.cpp:411	Logging to "/home/jiricmi/.cache/monero-project/monero-core/monero-wallet-gui.log"
2024-05-22 10:17:42.237	   7f99187cee40	WARNING	frontend	src/wallet/api/wallet.cpp:411	file:///nix/store/s55cz5ppcsda6b2ypnaxx9xi2zyxw1lz-qtquickcontrols-5.15.12/lib/qt-5.15.12/qml/QtQuick/Controls/ApplicationWindow.qml:259:9: QML ContentItem: Binding loop detected for property "implicitWidth"
2024-05-22 10:17:42.251	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:133	Exception: boost::wrapexcept<boost::system::system_error>
2024-05-22 10:17:42.251	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Unwound call stack:
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [1]  0xb0) [0x55de5014f342]:__cxa_throw+0xb0) [0x55de5014f342]
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [2] monero-wallet-gui(+0x112e0e) [0x55de5013be0e] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [3] monero-wallet-gui(+0x2077e9) [0x55de502307e9] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [4] monero-wallet-gui(+0x207859) [0x55de50230859] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [5] monero-wallet-gui(+0x2aed21) [0x55de502d7d21] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [6] monero-wallet-gui(+0x27f221) [0x55de502a8221] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [7] monero-wallet-gui(+0x20ec4a) [0x55de50237c4a] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [8] monero-wallet-gui(+0x20facd) [0x55de50238acd] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [9] monero-wallet-gui(+0x2103af) [0x55de502393af] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [10] monero-wallet-gui(+0x237231) [0x55de50260231] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [11] monero-wallet-gui(+0x5b8ae9) [0x55de505e1ae9] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [12] monero-wallet-gui(+0x5b94c8) [0x55de505e24c8] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [13] monero-wallet-gui(+0x5addf0) [0x55de505d6df0] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [14] monero-wallet-gui(+0x5ae85b) [0x55de505d785b] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [15] monero-wallet-gui(+0x3945f7) [0x55de503bd5f7] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [16] monero-wallet-gui(+0x396a4e) [0x55de503bfa4e] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [17] monero-wallet-gui(+0x337dd9) [0x55de50360dd9] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [18] monero-wallet-gui(+0x25c85e) [0x55de5028585e] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [19] monero-wallet-gui(+0x25cf2c) [0x55de50285f2c] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [20] monero-wallet-gui(+0x2874b5) [0x55de502b04b5] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [21] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe6efa) [0x7f991e6e6efa] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [22] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe386c) [0x7f991e6e386c] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [23] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x8e272) [0x7f991d47c272] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [24] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x109dcc) [0x7f991d4f7dcc] 
2024-05-22 10:17:42.258	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	
2024-05-22 10:17:42.260	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:133	Exception: boost::wrapexcept<boost::system::system_error>
2024-05-22 10:17:42.260	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Unwound call stack:
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [1]  0xb0) [0x55de5014f342]:__cxa_throw+0xb0) [0x55de5014f342]
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [2] monero-wallet-gui(+0x112e0e) [0x55de5013be0e] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [3] monero-wallet-gui(+0x2077e9) [0x55de502307e9] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [4] monero-wallet-gui(+0x207859) [0x55de50230859] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [5] monero-wallet-gui(+0x2aed21) [0x55de502d7d21] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [6] monero-wallet-gui(+0x27f221) [0x55de502a8221] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [7] monero-wallet-gui(+0x20ec4a) [0x55de50237c4a] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [8] monero-wallet-gui(+0x20facd) [0x55de50238acd] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [9] monero-wallet-gui(+0x2103af) [0x55de502393af] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [10] monero-wallet-gui(+0x237231) [0x55de50260231] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [11] monero-wallet-gui(+0x5b8ae9) [0x55de505e1ae9] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [12] monero-wallet-gui(+0x5b94c8) [0x55de505e24c8] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [13] monero-wallet-gui(+0x5addf0) [0x55de505d6df0] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [14] monero-wallet-gui(+0x5ae90b) [0x55de505d790b] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [15] monero-wallet-gui(+0x3944e6) [0x55de503bd4e6] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [16] monero-wallet-gui(+0x396a68) [0x55de503bfa68] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [17] monero-wallet-gui(+0x337dd9) [0x55de50360dd9] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [18] monero-wallet-gui(+0x25c85e) [0x55de5028585e] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [19] monero-wallet-gui(+0x25cf2c) [0x55de50285f2c] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [20] monero-wallet-gui(+0x2874b5) [0x55de502b04b5] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [21] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe6efa) [0x7f991e6e6efa] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [22] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe386c) [0x7f991e6e386c] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [23] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x8e272) [0x7f991d47c272] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [24] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x109dcc) [0x7f991d4f7dcc] 
2024-05-22 10:17:42.262	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	
2024-05-22 10:17:42.264	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:133	Exception: std::runtime_error
2024-05-22 10:17:42.264	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Unwound call stack:
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [1]  0xb0) [0x55de5014f342]:__cxa_throw+0xb0) [0x55de5014f342]
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [2] monero-wallet-gui(+0x1ae4be) [0x55de501d74be] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [3] monero-wallet-gui(+0x4210c7) [0x55de5044a0c7] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [4] monero-wallet-gui(+0x311a32) [0x55de5033aa32] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [5] monero-wallet-gui(+0x337da5) [0x55de50360da5] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [6] monero-wallet-gui(+0x25c85e) [0x55de5028585e] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [7] monero-wallet-gui(+0x25cf2c) [0x55de50285f2c] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [8] monero-wallet-gui(+0x2874b5) [0x55de502b04b5] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [9] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe6efa) [0x7f991e6e6efa] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [10] /nix/store/y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5Core.so.5(+0xe386c) [0x7f991e6e386c] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [11] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x8e272) [0x7f991d47c272] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	   [12] /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6(+0x109dcc) [0x7f991d4f7dcc] 
2024-05-22 10:17:42.266	   7f99169786c0	INFO	stacktrace	src/common/stack_trace.cpp:172	
```
