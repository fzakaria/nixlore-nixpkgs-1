From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Wed, 03 Dec 2025 18:27:01 +0000
Message-ID: <414478.c3608231289@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#issuecomment-3608231289
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414478`
Commit: [`f5ea30e608801d877d48877c65e31518a418f2f8`](https://github.com/NixOS/nixpkgs/commit/f5ea30e608801d877d48877c65e31518a418f2f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5ea30e608801d877d48877c65e31518a418f2f8..pull/414478/head))
Merge: [`0e9d13e760bec9ca424b2840a35dfdfd3520a3e4`](https://github.com/NixOS/nixpkgs/commit/0e9d13e760bec9ca424b2840a35dfdfd3520a3e4)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19900467803

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- headlines

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-vertical-canvas
- pc-ble-driver

  :white_check_mark: 85 packages built:

- alephone
- alephone.icons
- asio (asio_1_36_0)
- asio_1_32_0
- crow
- freedv
- gigedit
- hidviz
- hpx
- ioq3-scion
- jami
- libpulsar
- linuxsampler
- maa-assistant-arknights
- maa-cli
- mariadb-galera
- musikcube
- musikcube.dev
- nfd
- nixpkgs-manual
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
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- opendht
- opendht.dev
- opendht.lib
- opendht.man
- openvpn3
- pan-bindings
- python312Packages.pulsar-client
- python312Packages.pulsar-client.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- restinio
- snapcast
- websocketpp

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-color-monitor
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

pc-ble-driver
<pre>      |         ~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/test/util/src/test_util_adapter_wrapper.cpp:68:28:   required from here
   68 |         get_logger()-&gt;debug(&quot;{} sd_rpc_close {}&quot;, role(), testutil::errorToString(err_code));
      |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/nbzws3vkz282gf1p0mydxd28ckn8b0wr-fmt-12.0.0-dev/include/fmt/base.h:2308:29: error: passing &#x27;const fmt::v12::formatter&lt;testutil::Role&gt;&#x27; as &#x27;this&#x27; argument discards qualifiers [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
 2308 |     ctx.advance_to(cf.format(*static_cast&lt;qualified_type*&gt;(arg), ctx));
      |                    ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/test/util/include/test_util_adapter_wrapper.h:8:
/build/source/test/util/include/test_util_role.h:21:10: note:   in call to &#x27;decltype (ctx.out()) fmt::v12::formatter&lt;testutil::Role&gt;::format(const testutil::Role&amp;, FormatContext&amp;) [with FormatContext = fmt::v12::context; decltype (ctx.out()) = fmt::v12::basic_appender&lt;char&gt;]&#x27;
   21 |     auto format(const testutil::Role &amp;role, FormatContext &amp;ctx) -&gt; decltype(ctx.out())
      |          ^~~~~~
make[2]: *** [test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/build.make:135: test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/util/src/test_util_adapter_wrapper.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/test/util/src/test_util_conversion.cpp: In function &#x27;std::string testutil::asHex(const std::vector&lt;unsigned char&gt;&amp;)&#x27;:
/build/source/test/util/src/test_util_conversion.cpp:29:38: error: &#x27;join&#x27; is not a member of &#x27;fmt&#x27;
   29 |     return fmt::format(&quot;{:#x}&quot;, fmt::join(data, &quot; &quot;));
      |                                      ^~~~
make[2]: *** [test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/build.make:149: test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/util/src/test_util_conversion.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:615: test/CMakeFiles/test_serial_port_enum_sd_api_v2.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
