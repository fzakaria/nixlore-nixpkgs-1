From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.35.0 -> 0.36.0; hyprlandPlugins.hy3: 0.35.0 -> unstable-2024-02-23
Date: Thu, 29 Feb 2024 09:10:18 +0000
Message-ID: <292279.r1908338406@nixpkgs.nixlore.dev>
In-Reply-To: <292279@nixpkgs.nixlore.dev>
References: <292279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292279#pullrequestreview-1908338406
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hyprlandPlugins.hy3

  10 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprshot
- nwg-panel
- nwg-panel.dist
- waybar
- xdg-desktop-portal-hyprland

Build log for hy3:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ij95iwymxg9i2175jb1j6j1sh5skjkmy-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/share/doc/Hy3 -DCMAKE_INSTALL_INFODIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jpacmrx53j68ndmmjzgmv794a4f4x03d-hy3-0.35.0  
-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/492n7ylp2f9zn0k3vghv1snypgkzznc5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Checking for modules 'hyprland;pixman-1;libdrm;pango;pangocairo'
--   Found hyprland, version 0.36.0
--   Found pixman-1, version 0.43.2
--   Found libdrm, version 2.4.120
--   Found pango, version 1.51.0
--   Found pangocairo, version 1.51.0
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Configuring done (0.7s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash
[ 14%] Building CXX object CMakeFiles/hy3.dir/src/main.cpp.o
[ 28%] Building CXX object CMakeFiles/hy3.dir/src/dispatchers.cpp.o
[ 42%] Building CXX object CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o
[ 57%] Building CXX object CMakeFiles/hy3.dir/src/Hy3Node.cpp.o
[ 71%] Building CXX object CMakeFiles/hy3.dir/src/TabGroup.cpp.o
[ 85%] Building CXX object CMakeFiles/hy3.dir/src/SelectionHook.cpp.o
/build/source/src/Hy3Node.cpp: In member function 'void Hy3Node::recalcSizePosRecursive(bool)':
/build/source/src/Hy3Node.cpp:269:96: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  269 |         static const auto* gaps_in = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_in")->intValue;
      |                                                                                                ^~~~~~~~
      |                                                                                                getValue
/build/source/src/Hy3Node.cpp:270:98: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  270 |         static const auto* gaps_out = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_out")->intValue;
      |                                                                                                  ^~~~~~~~
      |                                                                                                  getValue
/build/source/src/Hy3Node.cpp:271:107: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  271 |         static const auto* group_inset = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:group_inset")->intValue;
      |                                                                                                           ^~~~~~~~
      |                                                                                                           getValue
/build/source/src/Hy3Node.cpp:272:110: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  272 |         static const auto* tab_bar_height = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:height")->intValue;
      |                                                                                                              ^~~~~~~~
      |                                                                                                              getValue
/build/source/src/Hy3Node.cpp:273:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  273 |         static const auto* tab_bar_padding = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:padding")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/TabGroup.cpp: In member function 'void Hy3TabBarEntry::prepareTexture(float, CBox&)':
/build/source/src/TabGroup.cpp:129:108: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  129 |         static const auto* s_rounding = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:rounding")->intValue;
      |                                                                                                            ^~~~~~~~
      |                                                                                                            getValue
/build/source/src/TabGroup.cpp:130:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  130 |         static const auto* render_text = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:render_text")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/TabGroup.cpp:131:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  131 |         static const auto* text_center = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:text_center")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/TabGroup.cpp:132:108: error: 'class Hyprlang::CConfigValue' has no member named 'strValue'
  132 |         static const auto* text_font = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:text_font")->strValue;
      |                                                                                                            ^~~~~~~~
/build/source/src/TabGroup.cpp:133:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  133 |         static const auto* text_height = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:text_height")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/TabGroup.cpp:134:114: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  134 |         static const auto* text_padding = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:text_padding")->intValue;
      |                                                                                                                  ^~~~~~~~
      |                                                                                                                  getValue
/build/source/src/TabGroup.cpp:135:110: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  135 |         static const auto* col_active = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.active")->intValue;
      |                                                                                                              ^~~~~~~~
      |                                                                                                              getValue
/build/source/src/TabGroup.cpp:136:110: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  136 |         static const auto* col_urgent = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.urgent")->intValue;
      |                                                                                                              ^~~~~~~~
      |                                                                                                              getValue
/build/source/src/TabGroup.cpp:137:114: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  137 |         static const auto* col_inactive = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.inactive")->intValue;
      |                                                                                                                  ^~~~~~~~
      |                                                                                                                  getValue
/build/source/src/TabGroup.cpp:138:120: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  138 |         static const auto* col_text_active = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.text.active")->intValue;
      |                                                                                                                        ^~~~~~~~
      |                                                                                                                        getValue
/build/source/src/TabGroup.cpp:139:120: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  139 |         static const auto* col_text_urgent = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.text.urgent")->intValue;
      |                                                                                                                        ^~~~~~~~
      |                                                                                                                        getValue
/build/source/src/TabGroup.cpp:140:124: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  140 |         static const auto* col_text_inactive = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:col.text.inactive")->intValue;
      |                                                                                                                            ^~~~~~~~
      |                                                                                                                            getValue
/build/source/src/TabGroup.cpp: In member function 'void Hy3TabGroup::updateWithGroup(Hy3Node&, bool)':
/build/source/src/TabGroup.cpp:455:96: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  455 |         static const auto* gaps_in = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_in")->intValue;
      |                                                                                                ^~~~~~~~
      |                                                                                                getValue
/build/source/src/TabGroup.cpp:456:98: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  456 |         static const auto* gaps_out = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_out")->intValue;
      |                                                                                                  ^~~~~~~~
      |                                                                                                  getValue
/build/source/src/TabGroup.cpp:458:78: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  458 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:height")->intValue;
      |                                                                              ^~~~~~~~
      |                                                                              getValue
/build/source/src/TabGroup.cpp: In member function 'void Hy3TabGroup::tick()':
/build/source/src/TabGroup.cpp:488:80: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  488 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:from_top")->intValue;
      |                                                                                ^~~~~~~~
      |                                                                                getValue
/build/source/src/TabGroup.cpp:490:79: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  490 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:padding")->intValue;
      |                                                                               ^~~~~~~~
      |                                                                               getValue
/build/source/src/TabGroup.cpp: In member function 'void Hy3TabGroup::renderTabBar()':
/build/source/src/TabGroup.cpp:532:75: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  532 |             &HyprlandAPI::getConfigValue(PHANDLE, "decoration:rounding")->intValue;
      |                                                                           ^~~~~~~~
      |                                                                           getValue
/build/source/src/TabGroup.cpp:534:80: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  534 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:from_top")->intValue;
      |                                                                                ^~~~~~~~
      |                                                                                getValue
/build/source/src/TabGroup.cpp:536:79: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  536 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:padding")->intValue;
      |                                                                               ^~~~~~~~
      |                                                                               getValue
/build/source/src/TabGroup.cpp: In lambda function:
/build/source/src/TabGroup.cpp:621:17: error: could not convert '{<expression error>, <expression error>}' from '<brace-enclosed initializer list>' to 'Vector2D'
  621 |                 };
      |                 ^
      |                 |
      |                 <brace-enclosed initializer list>
/build/source/src/TabGroup.cpp:622:103: error: could not convert '{<expression error>, scaled_size.Vector2D::y}' from '<brace-enclosed initializer list>' to 'Vector2D'
  622 |                 Vector2D entry_size = {((entry.width.fl() * size.x) - *padding) * scale, scaled_size.y};
      |                                                                                                       ^
      |                                                                                                       |
      |                                                                                                       <brace-enclosed initializer list>
/build/source/src/main.cpp: In function 'PLUGIN_DESCRIPTION_INFO pluginInit(void*)':
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:36:9: note: in expansion of macro 'CONF'
   36 |         CONF("no_gaps_when_only", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:36:9: note: in expansion of macro 'CONF'
   36 |         CONF("no_gaps_when_only", int, 0);
      |         ^~~~
In file included from /nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/managers/HookSystemManager.hpp:12,
                 from /nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/protocols/Screencopy.hpp:8,
                 from /nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/protocols/ToplevelExport.hpp:6,
                 from /nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/managers/ProtocolManager.hpp:4,
                 from /nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/Compositor.hpp:18,
                 from /build/source/src/main.cpp:4:
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:37:9: note: in expansion of macro 'CONF'
   37 |         CONF("node_collapse_policy", int, 2);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:37:9: note: in expansion of macro 'CONF'
   37 |         CONF("node_collapse_policy", int, 2);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:38:9: note: in expansion of macro 'CONF'
   38 |         CONF("group_inset", int, 10);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:38:9: note: in expansion of macro 'CONF'
   38 |         CONF("group_inset", int, 10);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:39:9: note: in expansion of macro 'CONF'
   39 |         CONF("tab_first_window", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:39:9: note: in expansion of macro 'CONF'
   39 |         CONF("tab_first_window", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:42:9: note: in expansion of macro 'CONF'
   42 |         CONF("tabs:height", int, 15);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:42:9: note: in expansion of macro 'CONF'
   42 |         CONF("tabs:height", int, 15);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:43:9: note: in expansion of macro 'CONF'
   43 |         CONF("tabs:padding", int, 5);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:43:9: note: in expansion of macro 'CONF'
   43 |         CONF("tabs:padding", int, 5);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:44:9: note: in expansion of macro 'CONF'
   44 |         CONF("tabs:from_top", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:44:9: note: in expansion of macro 'CONF'
   44 |         CONF("tabs:from_top", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:45:9: note: in expansion of macro 'CONF'
   45 |         CONF("tabs:rounding", int, 3);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:45:9: note: in expansion of macro 'CONF'
   45 |         CONF("tabs:rounding", int, 3);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:46:9: note: in expansion of macro 'CONF'
   46 |         CONF("tabs:render_text", int, 1);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:46:9: note: in expansion of macro 'CONF'
   46 |         CONF("tabs:render_text", int, 1);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:47:9: note: in expansion of macro 'CONF'
   47 |         CONF("tabs:text_center", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:47:9: note: in expansion of macro 'CONF'
   47 |         CONF("tabs:text_center", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'strValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:48:9: note: in expansion of macro 'CONF'
   48 |         CONF("tabs:text_font", str, "Sans");
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:48:9: note: in expansion of macro 'CONF'
   48 |         CONF("tabs:text_font", str, "Sans");
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:49:9: note: in expansion of macro 'CONF'
   49 |         CONF("tabs:text_height", int, 8);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:49:9: note: in expansion of macro 'CONF'
   49 |         CONF("tabs:text_height", int, 8);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:50:9: note: in expansion of macro 'CONF'
   50 |         CONF("tabs:text_padding", int, 3);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:50:9: note: in expansion of macro 'CONF'
   50 |         CONF("tabs:text_padding", int, 3);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:51:9: note: in expansion of macro 'CONF'
   51 |         CONF("tabs:col.active", int, 0xff32b4ff);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:51:9: note: in expansion of macro 'CONF'
   51 |         CONF("tabs:col.active", int, 0xff32b4ff);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:52:9: note: in expansion of macro 'CONF'
   52 |         CONF("tabs:col.urgent", int, 0xffff4f4f);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:52:9: note: in expansion of macro 'CONF'
   52 |         CONF("tabs:col.urgent", int, 0xffff4f4f);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:53:9: note: in expansion of macro 'CONF'
   53 |         CONF("tabs:col.inactive", int, 0x80808080);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:53:9: note: in expansion of macro 'CONF'
   53 |         CONF("tabs:col.inactive", int, 0x80808080);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:54:9: note: in expansion of macro 'CONF'
   54 |         CONF("tabs:col.text.active", int, 0xff000000);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:54:9: note: in expansion of macro 'CONF'
   54 |         CONF("tabs:col.text.active", int, 0xff000000);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:55:9: note: in expansion of macro 'CONF'
   55 |         CONF("tabs:col.text.urgent", int, 0xff000000);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:55:9: note: in expansion of macro 'CONF'
   55 |         CONF("tabs:col.text.urgent", int, 0xff000000);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:56:9: note: in expansion of macro 'CONF'
   56 |         CONF("tabs:col.text.inactive", int, 0xff000000);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:56:9: note: in expansion of macro 'CONF'
   56 |         CONF("tabs:col.text.inactive", int, 0xff000000);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:59:9: note: in expansion of macro 'CONF'
   59 |         CONF("autotile:enable", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:59:9: note: in expansion of macro 'CONF'
   59 |         CONF("autotile:enable", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:60:9: note: in expansion of macro 'CONF'
   60 |         CONF("autotile:ephemeral_groups", int, 1);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:60:9: note: in expansion of macro 'CONF'
   60 |         CONF("autotile:ephemeral_groups", int, 1);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:61:9: note: in expansion of macro 'CONF'
   61 |         CONF("autotile:trigger_height", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:61:9: note: in expansion of macro 'CONF'
   61 |         CONF("autotile:trigger_height", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'intValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:62:9: note: in expansion of macro 'CONF'
   62 |         CONF("autotile:trigger_width", int, 0);
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:62:9: note: in expansion of macro 'CONF'
   62 |         CONF("autotile:trigger_width", int, 0);
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/main.cpp:33:100: error: C99 designator 'strValue' outside aggregate initializer
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:63:9: note: in expansion of macro 'CONF'
   63 |         CONF("autotile:workspaces", str, "all");
      |         ^~~~
/build/source/src/main.cpp:33:100: error: invalid use of incomplete type 'struct SConfigValue'
   33 |         HyprlandAPI::addConfigValue(PHANDLE, "plugin:hy3:" NAME, SConfigValue {.TYPE##Value = VALUE})
      |                                                                                                    ^
/build/source/src/main.cpp:63:9: note: in expansion of macro 'CONF'
   63 |         CONF("autotile:workspaces", str, "all");
      |         ^~~~
/nix/store/7y1kdqvygi9ywgf839w3p2a7zb88c78s-hyprland-0.36.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:63:8: note: forward declaration of 'struct SConfigValue'
   63 | struct SConfigValue;
      |        ^~~~~~~~~~~~
/build/source/src/Hy3Layout.cpp: In member function 'void Hy3Layout::insertNode(Hy3Node&)':
/build/source/src/Hy3Layout.cpp:181:99: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  181 |                             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tab_first_window")->intValue;
      |                                                                                                   ^~~~~~~~
      |                                                                                                   getValue
/build/source/src/Hy3Layout.cpp:229:117: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  229 |                 static const auto* at_enable = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:autotile:enable")->intValue;
      |                                                                                                                     ^~~~~~~~
      |                                                                                                                     getValue
/build/source/src/Hy3Layout.cpp:230:130: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  230 |                 static const auto* at_ephemeral = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:autotile:ephemeral_groups")->intValue;
      |                                                                                                                                  ^~~~~~~~
      |                                                                                                                                  getValue
/build/source/src/Hy3Layout.cpp:231:131: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  231 |                 static const auto* at_trigger_width = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:autotile:trigger_width")->intValue;
      |                                                                                                                                   ^~~~~~~~
      |                                                                                                                                   getValue
/build/source/src/Hy3Layout.cpp:232:133: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  232 |                 static const auto* at_trigger_height = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:autotile:trigger_height")->intValue;
      |                                                                                                                                     ^~~~~~~~
      |                                                                                                                                     getValue
/build/source/src/Hy3Layout.cpp: In member function 'virtual void Hy3Layout::onWindowRemovedTiling(CWindow*)':
/build/source/src/Hy3Layout.cpp:284:87: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  284 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:node_collapse_policy")->intValue;
      |                                                                                       ^~~~~~~~
      |                                                                                       getValue
/build/source/src/Hy3Layout.cpp: In member function 'virtual void Hy3Layout::resizeActiveWindow(const Vector2D&, eRectCorner, CWindow*)':
/build/source/src/Hy3Layout.cpp:414:82: error: request for member 'intValue' in '* g_pConfigManager.std::unique_ptr<CConfigManager>::operator->()->CConfigManager::getConfigValuePtr(std::__cxx11::basic_string<char>(((const char*)"misc:animate_manual_resizes"), std::allocator<char>()))', which is of non-class type 'void* const'
  414 |             &g_pConfigManager->getConfigValuePtr("misc:animate_manual_resizes")->intValue;
      |                                                                                  ^~~~~~~~
/build/source/src/Hy3Layout.cpp: In member function 'virtual void Hy3Layout::fullscreenRequestForWindow(CWindow*, eFullscreenMode, bool)':
/build/source/src/Hy3Layout.cpp:654:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  654 |                         static const auto* gaps_in = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_in")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/Hy3Layout.cpp:655:114: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
  655 |                         static const auto* gaps_out = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_out")->intValue;
      |                                                                                                                  ^~~~~~~~
      |                                                                                                                  getValue
/build/source/src/Hy3Layout.cpp: In member function 'virtual CWindow* Hy3Layout::getNextWindowCandidate(CWindow*)':
/build/source/src/Hy3Layout.cpp:742:36: error: 'class CWindow' has no member named 'm_bNoFocus'
  742 |                             && !w->m_bNoFocus && w.get() != window)
      |                                    ^~~~~~~~~~
/build/source/src/Hy3Layout.cpp: In member function 'void Hy3Layout::moveNodeToWorkspace(int, std::string, bool)':
/build/source/src/Hy3Layout.cpp:1075:23: warning: unused variable 'parent' [-Wunused-variable]
 1075 |                 auto* parent = node->removeFromParentRecursive(&expand_actor);
      |                       ^~~~~~
/build/source/src/Hy3Layout.cpp:1094:91: error: request for member 'intValue' in '* g_pConfigManager.std::unique_ptr<CConfigManager>::operator->()->CConfigManager::getConfigValuePtr(std::__cxx11::basic_string<char>(((const char*)"binds:allow_workspace_cycles"), std::allocator<char>()))', which is of non-class type 'void* const'
 1094 |                     &g_pConfigManager->getConfigValuePtr("binds:allow_workspace_cycles")->intValue;
      |                                                                                           ^~~~~~~~
/build/source/src/Hy3Layout.cpp: In function 'Hy3Node* findTabBarAt(Hy3Node&, Vector2D, Hy3Node**)':
/build/source/src/Hy3Layout.cpp:1159:96: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1159 |         static const auto* gaps_in = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_in")->intValue;
      |                                                                                                ^~~~~~~~
      |                                                                                                getValue
/build/source/src/Hy3Layout.cpp:1160:98: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1160 |         static const auto* gaps_out = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_out")->intValue;
      |                                                                                                  ^~~~~~~~
      |                                                                                                  getValue
/build/source/src/Hy3Layout.cpp:1161:110: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1161 |         static const auto* tab_bar_height = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:height")->intValue;
      |                                                                                                              ^~~~~~~~
      |                                                                                                              getValue
/build/source/src/Hy3Layout.cpp:1162:112: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1162 |         static const auto* tab_bar_padding = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:tabs:padding")->intValue;
      |                                                                                                                ^~~~~~~~
      |                                                                                                                getValue
/build/source/src/Hy3Layout.cpp: In member function 'void Hy3Layout::expand(int, ExpandOption, ExpandFullscreenOption)':
/build/source/src/Hy3Layout.cpp:1405:1: warning: label 'unfullscreen' defined but not used [-Wunused-label]
 1405 | unfullscreen:
      | ^~~~~~~~~~~~
/build/source/src/Hy3Layout.cpp: In member function 'void Hy3Layout::applyNodeDataToWindow(Hy3Node*, bool)':
/build/source/src/Hy3Layout.cpp:1571:96: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1571 |         static const auto* gaps_in = &HyprlandAPI::getConfigValue(PHANDLE, "general:gaps_in")->intValue;
      |                                                                                                ^~~~~~~~
      |                                                                                                getValue
/build/source/src/Hy3Layout.cpp:1572:123: error: 'class Hyprlang::CConfigValue' has no member named 'intValue'; did you mean 'getValue'?
 1572 |         static const auto* single_window_no_gaps = &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:no_gaps_when_only")->intValue;
      |                                                                                                                           ^~~~~~~~
      |                                                                                                                           getValue
/build/source/src/Hy3Layout.cpp: In member function 'void Hy3Layout::updateAutotileWorkspaces()':
/build/source/src/Hy3Layout.cpp:1893:86: error: 'class Hyprlang::CConfigValue' has no member named 'strValue'
 1893 |             &HyprlandAPI::getConfigValue(PHANDLE, "plugin:hy3:autotile:workspaces")->strValue;
      |                                                                                      ^~~~~~~~
/build/source/src/Hy3Node.cpp: In member function 'CWindow* Hy3Node::bringToTop()':
/build/source/src/Hy3Node.cpp:178:1: warning: control reaches end of non-void function [-Wreturn-type]
  178 | }
      | ^
/build/source/src/Hy3Node.cpp: In member function 'Hy3Node* Hy3Node::getFocusedNode(bool, bool)':
/build/source/src/Hy3Node.cpp:241:1: warning: control reaches end of non-void function [-Wreturn-type]
  241 | }
      | ^
/build/source/src/Hy3Node.cpp: In member function 'bool Hy3Node::isUrgent()':
/build/source/src/Hy3Node.cpp:588:1: warning: control reaches end of non-void function [-Wreturn-type]
  588 | }
      | ^
make[2]: *** [CMakeFiles/hy3.dir/build.make:76: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/hy3.dir/build.make:118: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:132: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
/build/source/src/Hy3Layout.cpp: In member function 'virtual CWindow* Hy3Layout::getNextWindowCandidate(CWindow*)':
/build/source/src/Hy3Layout.cpp:756:1: warning: control reaches end of non-void function [-Wreturn-type]
  756 | }
      | ^
/build/source/src/Hy3Layout.cpp: In member function 'bool Hy3Layout::shouldRenderSelected(CWindow*)':
/build/source/src/Hy3Layout.cpp:1435:1: warning: control reaches end of non-void function [-Wreturn-type]
 1435 | }
      | ^
make[2]: *** [CMakeFiles/hy3.dir/build.make:104: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
