From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Wed, 03 Dec 2025 13:33:32 +0000
Message-ID: <414478.c3606883021@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#issuecomment-3606883021
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414478`
Commit: [`289d5c04e057c540e9bce707ca221321a032aad6`](https://github.com/NixOS/nixpkgs/commit/289d5c04e057c540e9bce707ca221321a032aad6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/289d5c04e057c540e9bce707ca221321a032aad6..pull/414478/head))
Merge: [`9281acc8bb971441537762b754374c51ed423eb7`](https://github.com/NixOS/nixpkgs/commit/9281acc8bb971441537762b754374c51ed423eb7)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19893500738

---
### `x86_64-linux`

  :x: 68 packages failed to build:

- asio_1_33_0
- crow
- freedv
- hidviz
- hpx
- libpulsar
- mariadb-galera
- nuraft
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- openvpn3
- pc-ble-driver
- python312Packages.pulsar-client
- python312Packages.pulsar-client.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- sioclient

  :white_check_mark: 18 packages built:

- alephone
- alephone.icons
- asio (asio_1_36_0)
- gigedit
- ioq3-scion
- jami
- linuxsampler
- maa-assistant-arknights
- maa-cli
- musikcube
- musikcube.dev
- opendht
- opendht.dev
- opendht.lib
- opendht.man
- pan-bindings
- restinio
- snapcast

---

Error logs: `x86_64-linux`

asio_1_33_0
<pre>autoreconf: export WARNINGS=
autoreconf: Entering directory &#x27;.&#x27;
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf --force
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:7: installing &#x27;./compile&#x27;
configure.ac:6: installing &#x27;./config.guess&#x27;
configure.ac:6: installing &#x27;./config.sub&#x27;
configure.ac:4: installing &#x27;./install-sh&#x27;
configure.ac:4: installing &#x27;./missing&#x27;
Makefile.am:3: error: &#x27;noarch_pkgconfig_DATA&#x27; is used but &#x27;noarch_pkgconfigdir&#x27; is undefined
src/examples/cpp11/Makefile.am: installing &#x27;./depcomp&#x27;
parallel-tests: installing &#x27;./test-driver&#x27;
autoreconf: error: automake failed with exit status: 1</pre>

crow
<pre>      |           ^~~~~~~~~~
      |           use_service
/build/source/tests/unittest.cpp: In lambda function:
/build/source/tests/unittest.cpp:4120:33: error: &#x27;is&#x27; was not declared in this scope
 4120 |         asio::ip::tcp::socket c(is);
      |                                 ^~
/build/source/tests/unittest.cpp:4122:30: error: &#x27;from_string&#x27; is not a member of &#x27;asio::ip::address&#x27;
 4122 |           asio::ip::address::from_string(LOCALHOST_ADDRESS), 45451));
      |                              ^~~~~~~~~~~
[ 63%] Linking CXX executable mustachetest
[ 63%] Built target mustachetest
[ 72%] Building CXX object tests/external_definition/CMakeFiles/test_external_definition.dir/main.cpp.o
make[2]: *** [tests/CMakeFiles/unittest.dir/build.make:79: tests/CMakeFiles/unittest.dir/unittest.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:233: tests/CMakeFiles/unittest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 81%] Linking CXX executable test_multi_file
[ 81%] Built target test_multi_file
[ 90%] Linking CXX executable test_external_definition
[ 90%] Built target test_external_definition
make: *** [Makefile:166: all] Error 2</pre>

hidviz
<pre>/nix/store/5bm2y1z5mx1c1gb1bjs3m3b2njy7lbsp-asio-1.36.0/include/asio/basic_waitable_timer.hpp:211:3: note: candidate: &#x27;asio::basic_waitable_timer&lt;Clock, WaitTraits, Executor&gt;::basic_waitable_timer(const executor_type&amp;, const time_point&amp;) [with Clock = std::chrono::_V2::steady_clock; WaitTraits = asio::wait_traits&lt;std::chrono::_V2::steady_clock&gt;; Executor = asio::any_io_executor; executor_type = asio::any_io_executor; time_point = std::chrono::time_point&lt;std::chrono::_V2::steady_clock, std::chrono::duration&lt;long int, std::ratio&lt;1, 1000000000&gt; &gt; &gt;]&#x27;
  211 |   basic_waitable_timer(const executor_type&amp; ex, const time_point&amp; expiry_time)
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/5bm2y1z5mx1c1gb1bjs3m3b2njy7lbsp-asio-1.36.0/include/asio/basic_waitable_timer.hpp:211:3: note:   candidate expects 2 arguments, 1 provided
/nix/store/5bm2y1z5mx1c1gb1bjs3m3b2njy7lbsp-asio-1.36.0/include/asio/basic_waitable_timer.hpp:177:12: note: candidate: &#x27;asio::basic_waitable_timer&lt;Clock, WaitTraits, Executor&gt;::basic_waitable_timer(const executor_type&amp;) [with Clock = std::chrono::_V2::steady_clock; WaitTraits = asio::wait_traits&lt;std::chrono::_V2::steady_clock&gt;; Executor = asio::any_io_executor; executor_type = asio::any_io_executor]&#x27;
  177 |   explicit basic_waitable_timer(const executor_type&amp; ex)
      |            ^~~~~~~~~~~~~~~~~~~~
/nix/store/5bm2y1z5mx1c1gb1bjs3m3b2njy7lbsp-asio-1.36.0/include/asio/basic_waitable_timer.hpp:177:12: note:   conversion of argument 1 would be ill-formed:
/build/source/libhidx/libhidx_server/src/Server.cc: In lambda function:
/build/source/libhidx/libhidx_server/src/Server.cc:402:19: error: &#x27;asio::steady_timer&#x27; {aka &#x27;class asio::basic_waitable_timer&lt;std::chrono::_V2::steady_clock&gt;&#x27;} has no member named &#x27;expires_from_now&#x27;
  402 |             timer.expires_from_now(500ms);
      |                   ^~~~~~~~~~~~~~~~
/build/source/libhidx/libhidx_server/src/Server.cc: In function &#x27;void libhidx::server::run(std::string, bool)&#x27;:
/build/source/libhidx/libhidx_server/src/Server.cc:407:19: error: &#x27;asio::steady_timer&#x27; {aka &#x27;class asio::basic_waitable_timer&lt;std::chrono::_V2::steady_clock&gt;&#x27;} has no member named &#x27;expires_from_now&#x27;
  407 |             timer.expires_from_now(500ms);
      |                   ^~~~~~~~~~~~~~~~
make[2]: *** [libhidx/libhidx_server/CMakeFiles/hidx_server.dir/build.make:87: libhidx/libhidx_server/CMakeFiles/hidx_server.dir/src/Server.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:327: libhidx/libhidx_server/CMakeFiles/hidx_server.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hpx
<pre>make[2]: *** Waiting for unfinished jobs....
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/cmdline.cpp.o
[  8%] Building CXX object libs/core/util/CMakeFiles/hpx_util.dir/src/sed_transform.cpp.o
make[2]: *** [libs/core/asio/CMakeFiles/hpx_asio.dir/build.make:79: libs/core/asio/CMakeFiles/hpx_asio.dir/src/asio_util.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:76925: libs/core/asio/CMakeFiles/hpx_asio.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/config_file.cpp.o
[  8%] Built target hpx_prefix
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/convert.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/options_description.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/parsers.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/positional_options.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/split.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/utf8_codecvt_facet.cpp.o
[  8%] Built target hpx_util
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/value_semantic.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/variables_map.cpp.o
[  8%] Building CXX object libs/core/program_options/CMakeFiles/hpx_program_options.dir/src/winmain.cpp.o
[  8%] Built target hpx_program_options
make: *** [Makefile:146: all] Error 2</pre>

libpulsar
<pre>-- LINK_STATIC:  OFF
CMake Warning (dev) at LegacyFindPackages.cmake:74 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:149 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Boost (missing: Boost_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:2437 (find_package_handle_standard_args)
  LegacyFindPackages.cmake:74 (find_package)
  CMakeLists.txt:149 (include)

-- Configuring incomplete, errors occurred!</pre>

mariadb-galera
<pre>/build/source/galerautils/src/gu_asio_io_service_impl.hpp:19:10: fatal error: asio/io_service.hpp: No such file or directory
   19 | #include &quot;asio/io_service.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [galerautils/src/CMakeFiles/galerautilsxx.dir/build.make:387: galerautils/src/CMakeFiles/galerautilsxx.dir/gu_asio.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/galerautils/src/gu_asio_stream_engine.cpp:9:
/build/source/galerautils/src/gu_asio_io_service_impl.hpp:19:10: fatal error: asio/io_service.hpp: No such file or directory
   19 | #include &quot;asio/io_service.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [galerautils/src/CMakeFiles/galerautilsxx.dir/build.make:415: galerautils/src/CMakeFiles/galerautilsxx.dir/gu_asio_stream_engine.cpp.o] Error 1
In file included from /build/source/galerautils/src/gu_asio_datagram.cpp:9:
/build/source/galerautils/src/gu_asio_io_service_impl.hpp:19:10: fatal error: asio/io_service.hpp: No such file or directory
   19 | #include &quot;asio/io_service.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [galerautils/src/CMakeFiles/galerautilsxx.dir/build.make:401: galerautils/src/CMakeFiles/galerautilsxx.dir/gu_asio_datagram.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:620: galerautils/src/CMakeFiles/galerautilsxx.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

nuraft
<pre> 1812 |     io_svc_.stop();
      |     ^~~~~~~
/build/source/src/asio_service.cxx: In member function &#x27;virtual void nuraft::asio_service::schedule(nuraft::ptr&lt;nuraft::delayed_task&gt;&amp;, nuraft::int32)&#x27;:
/build/source/src/asio_service.cxx:1835:63: error: &#x27;class nuraft::asio_service_impl&#x27; has no member named &#x27;io_svc_&#x27;
 1835 |         task-&gt;set_impl_context( new asio::steady_timer(impl_-&gt;io_svc_),
      |                                                               ^~~~~~~
/build/source/src/asio_service.cxx: In member function &#x27;virtual nuraft::ptr&lt;nuraft::rpc_client&gt; nuraft::asio_service::create_client(const std::string&amp;)&#x27;:
/build/source/src/asio_service.cxx:1906:27: error: &#x27;class nuraft::asio_service_impl&#x27; has no member named &#x27;io_svc_&#x27;
 1906 |                    impl_-&gt;io_svc_,
      |                           ^~~~~~~
/build/source/src/asio_service.cxx: In member function &#x27;nuraft::ptr&lt;nuraft::rpc_listener&gt; nuraft::asio_service::create_rpc_listener(nuraft::ushort, nuraft::ptr&lt;nuraft::logger&gt;&amp;)&#x27;:
/build/source/src/asio_service.cxx:1920:31: error: &#x27;class nuraft::asio_service_impl&#x27; has no member named &#x27;io_svc_&#x27;
 1920 |                        impl_-&gt;io_svc_,
      |                               ^~~~~~~
[ 14%] Building CXX object CMakeFiles/RAFT_CORE_OBJ.dir/src/handle_custom_notification.cxx.o
[ 16%] Building CXX object CMakeFiles/RAFT_CORE_OBJ.dir/src/handle_commit.cxx.o
make[2]: *** [CMakeFiles/RAFT_CORE_OBJ.dir/build.make:79: CMakeFiles/RAFT_CORE_OBJ.dir/src/asio_service.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:201: CMakeFiles/RAFT_CORE_OBJ.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

obs-studio
<pre>/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp:991:39: error: &#x27;end&#x27; was not declared in this scope
  991 |             for (it = iterator; it != end; ++it) {
      |                                       ^~~
/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp:991:39: note: suggested alternatives:
/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/valarray:1265:5: note:   &#x27;std::end&#x27;
 1265 |     end(const valarray&lt;_Tp&gt;&amp; __va) noexcept
      |     ^~~
/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/bits/fs_dir.h:613:3: note:   &#x27;std::filesystem::__cxx11::end&#x27;
  613 |   end(recursive_directory_iterator) noexcept
      |   ^~~
/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp: In member function &#x27;void websocketpp::transport::asio::endpoint&lt;config&gt;::handle_connect(transport_con_ptr, timer_ptr, websocketpp::transport::connect_handler, const asio::error_code&amp;)&#x27;:
/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp:1080:42: error: &#x27;using std::__shared_ptr_access&lt;asio::basic_waitable_timer&lt;std::chrono::_V2::steady_clock&gt;, __gnu_cxx::_S_atomic, false, false&gt;::element_type = class asio::basic_waitable_timer&lt;std::chrono::_V2::steady_clock&gt;&#x27; {aka &#x27;class asio::basic_waitable_timer&lt;std::chrono::_V2::steady_clock&gt;&#x27;} has no member named &#x27;expires_from_now&#x27;
 1080 |             lib::asio::is_neg(con_timer-&gt;expires_from_now()))
      |                                          ^~~~~~~~~~~~~~~~
/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp: In member function &#x27;std::error_code websocketpp::transport::asio::endpoint&lt;config&gt;::init(transport_con_ptr)&#x27;:
/nix/store/pcs1w8m5785qmfphazhk9mgbgbd8lbd0-websocket++-0.8.2/include/websocketpp/transport/asio/endpoint.hpp:1122:30: error: &#x27;m_io_service&#x27; was not declared in this scope; did you mean &#x27;obs_service&#x27;?
 1122 |         ec = tcon-&gt;init_asio(m_io_service);
      |                              ^~~~~~~~~~~~
      |                              obs_service
ninja: build stopped: subcommand failed.</pre>

openvpn3
<pre>[31/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_netcfg-changetype.cpp.o
[32/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_netcfg-changeevent.cpp.o
[33/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_proxy-netcfg-mgr.cpp.o
[34/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_netcfg-signals.cpp.o
[35/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_netcfg-subscriptions.cpp.o
[36/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o
FAILED: [code=1] libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o
g++ -Ilibnetcfgmgr.a.p -I. -I.. -I../openvpn3-core -I/nix/store/5bm2y1z5mx1c1gb1bjs3m3b2njy7lbsp-asio-1.36.0/include -Isrc -I../src -I/nix/store/d8zw3hk6w98vcy7mma5l7s0b7xdihicj-jsoncpp-1.9.6-dev/include -I/nix/store/zyh3hv04y0s0lx77h1a8arn329b38s7g-lz4-1.10.0-dev/include -I/nix/store/4xzf35hvsmbs585nawkbsiinlwybnk33-systemd-258.2-dev/include -I/nix/store/58bvn3bqb0fnj324v7hyqw0dxcz6j569-tinyxml2-11.0.0/include -I/nix/store/6q6d9k90bny616n6bqj8pp7spkb6si0g-gdbuspp-3/include -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0 -I/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/glib-2.0/include -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include -I/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/gio-unix-2.0 -I/nix/store/fgp3b5rswrc6p21mgj6nghl0xdnpvy79-libcap-ng-0.8.5-dev/include -I/nix/store/qbm5ppqnmfgrp1bvhikwsr008fpkia86-libnl-3.11.0-dev/include/libnl3 -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/496851naxyd1nbgdkcpc659qi8laf1kz-util-linux-minimal-2.41.2-dev/include/uuid -I/nix/store/8lql16s1xfd5rmi73aa80ivkg09py9n5-protobuf-32.1/include -I/nix/store/p5314z5qflsdplmxrk3527vdzbym5mk7-abseil-cpp-20250814.1/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 -Wno-non-virtual-dtor -DOVPN_TINYXML2_HAS_ERROR_NAME -DOVPN_TINYXML2_HAS_ERROR_STR -fPIC -DPROTOBUF_USE_DLLS -DNOMINMAX -pthread -MD -MQ libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o -MF libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o.d -o libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o -c ../src/netcfg/dns/proxy-systemd-resolved.cpp
../src/netcfg/dns/proxy-systemd-resolved.cpp: In member function &#x27;void NetCfg::DNS::resolved::Link::BackgroundCall(const std::string&amp;, GVariant*)&#x27;:
../src/netcfg/dns/proxy-systemd-resolved.cpp:470:16: error: &#x27;class asio::io_context&#x27; has no member named &#x27;post&#x27;
  470 |     asio_proxy.post(
      |                ^~~~
../src/netcfg/dns/proxy-systemd-resolved.cpp: In lambda function:
../src/netcfg/dns/proxy-systemd-resolved.cpp:589:19: error: &#x27;asio::io_service&#x27; has not been declared
  589 |             asio::io_service::work asio_work{asio_proxy};
      |                   ^~~~~~~~~~
[37/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_dns_systemd-resolved-ipaddr.cpp.o
[38/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_proxy-netcfg-device.cpp.o
[39/158] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_dns_systemd-resolved.cpp.o
ninja: build stopped: subcommand failed.</pre>

pc-ble-driver
<pre>/build/source/src/common/transport/uart_transport.cpp: In lambda function:
/build/source/src/common/transport/uart_transport.cpp:350:34: error: base operand of &#x27;-&gt;&#x27; is not a pointer
  350 |                     if (ioService-&gt;stopped())
      |                                  ^~
/build/source/src/common/transport/uart_transport.cpp:352:34: error: base operand of &#x27;-&gt;&#x27; is not a pointer
  352 |                         ioService-&gt;restart();
      |                                  ^~
/build/source/src/common/transport/uart_transport.cpp:355:49: error: base operand of &#x27;-&gt;&#x27; is not a pointer
  355 |                     const auto count = ioService-&gt;run();
      |                                                 ^~
/build/source/src/common/transport/uart_transport.cpp: In member function &#x27;virtual uint32_t UartTransport::impl::close()&#x27;:
/build/source/src/common/transport/uart_transport.cpp:455:22: error: base operand of &#x27;-&gt;&#x27; is not a pointer
  455 |             ioService-&gt;stop();
      |                      ^~
/build/source/src/common/transport/uart_transport.cpp:467:23: error: request for member &#x27;reset&#x27; in &#x27;((UartTransport::impl*)this)-&gt;UartTransport::impl::ioService&#x27;, which is of non-class type &#x27;int&#x27;
  467 |             ioService.reset();
      |                       ^~~~~
make[2]: *** [CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/build.make:1871: CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/common/transport/uart_transport.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:199: CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

sioclient
<pre>/build/source/src/internal/sio_client_impl.h:39:10: fatal error: asio/io_service.hpp: No such file or directory
   39 | #include &lt;asio/io_service.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/sio_client.cpp:8:
/build/source/src/internal/sio_client_impl.h:39:10: fatal error: asio/io_service.hpp: No such file or directory
   39 | #include &lt;asio/io_service.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/sioclient.dir/build.make:93: CMakeFiles/sioclient.dir/src/sio_socket.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/sioclient.dir/build.make:79: CMakeFiles/sioclient.dir/src/sio_client.cpp.o] Error 1
In file included from /build/source/src/internal/sio_client_impl.cpp:9:
/build/source/src/internal/sio_client_impl.h:39:10: fatal error: asio/io_service.hpp: No such file or directory
   39 | #include &lt;asio/io_service.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/sioclient.dir/build.make:107: CMakeFiles/sioclient.dir/src/internal/sio_client_impl.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/sioclient.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
