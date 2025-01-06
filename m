From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: torrenttools
Date: Mon, 06 Jan 2025 02:43:45 +0000
Message-ID: <371332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371332
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *torrenttools*

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nkbfifhp4fiv3jrlgmjwlxfk0xj162pq-torrenttools
unpacking source archive /nix/store/zk4nfnps1b81b0xrkrknh7jx9pajhhww-cliprogress
unpacking source archive /nix/store/44iij189vbzwc1x714xfrd4vd0v09a28-dottorrent
unpacking source archive /nix/store/7vrwi0q56m68dk8g09q4lnalm968ms5z-termcontrol
source root is torrenttools
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/bv1ig07xfh0pff0n2mgyx5bp472b6dl6-fmt-9.patch
patching file include/file_matcher.hpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dwpgh1xcvy2zyngcys93alvw11nk0hc7-torrenttools-0.6.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dwpgh1>
-- The CXX compiler identification is GNU 14.2.1
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Local installation of dependency Catch2 found.
-- Local installation of dependency fmt found.
-- Local installation of dependency gsl-lite found.
-- Local installation of dependency CLI11 found.
-- Local installation of dependency expected-lite found.
-- Local installation of dependency nlohmann_json found.
-- Local installation of dependency re2 found.
-- Local installation of dependency yaml-cpp found.
-- Local installation of dependency ctre found.
-- Local installation of dependency PalSigslot found.
-- Local installation of dependency date found.
-- Local installation of dependency bencode found.
-- Source directory for dependency termcontrol found.
-- Target of dependency fmt already exist in project.
-- Target of dependency gsl-lite already exist in project.
-- Target of dependency ctre already exist in project.
-- Source directory for dependency cliprogress found.
-- Target of dependency fmt already exist in project.
-- Target of dependency gsl-lite already exist in project.
-- Target of dependency ctre already exist in project.
-- Target of dependency PalSigslot already exist in project.
-- Target of dependency termcontrol already exist in project.
-- Source directory for dependency dottorrent found.
-- Target of dependency fmt already exist in project.
-- Target of dependency expected-lite already exist in project.
-- Target of dependency gsl-lite already exist in project.
-- Target of dependency bencode already exist in project.
-- Found OpenSSL: /nix/store/h1ydpxkw9qhjdxjpic1pdc2nirggyy6f-openssl-3.3.2/lib/libcrypto.so (found version "3.3.2")
-- Using cryptographic library: OpenSSL
-- Found Threads: TRUE
-- /build/torrenttools/cmake/nix/store/ixgkggvmacv32h3yg30nsriv65054rd7-catch2-2.13.10/lib/cmake/Catch2
-- Install prefix: /nix/store/dwpgh1xcvy2zyngcys93alvw11nk0hc7-torrenttools-0.6.2
-- Install sysconf dir: /nix/store/dwpgh1xcvy2zyngcys93alvw11nk0hc7-torrenttools-0.6.2/etc/torrenttools
-- Configuring done (0.4s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/torrenttools/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/hasher/backends/gcrypt.cpp.o
[2/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/hasher/backends/isal.cpp.o
[3/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/hasher/backends/wincng.cpp.o
[4/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/hasher/backends/wolfssl.cpp.o
[5/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/percent_encode.cpp.o
[6/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/hasher/backends/openssl.cpp.o
[7/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/announce_url_list.cpp.o
[8/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/chunk_reader.cpp.o
[9/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/chunk_hasher_multi_buffer.cpp.o
[10/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/chunk_hasher_single_buffer.cpp.o
[11/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/chunk_processor_base.cpp.o
[12/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/storage_hasher.cpp.o
[13/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/storage_verifier.cpp.o
[14/96] Building CXX object external/cliprogress/CMakeFiles/cliprogress.dir/src/application.cpp.o
[15/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_checksum_hasher.cpp.o
[16/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/file_storage.cpp.o
[17/96] Building CXX object external/cliprogress/CMakeFiles/cliprogress.dir/src/widget.cpp.o
In file included from /build/torrenttools/external/termcontrol/include/termcontrol/detail/control_sequence.hpp:15,
                 from /build/torrenttools/external/termcontrol/include/termcontrol/termcontrol.hpp:5,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/events/event.hpp:4,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/application.hpp:8,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/widget.hpp:13,
                 from /build/torrenttools/external/cliprogress/src/widget.cpp:2:
In member function 'constexpr CharT* termcontrol::detail::format_int<N, CharT>::format_decimal(long long unsigned int) [with long unsigned int N = 1; CharT = char]',
    inlined from 'constexpr termcontrol::detail::format_int<N, CharT>::format_int(uint8_t) [with long unsigned int N = 1; CharT = char]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:119:45,
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter(OutputIterator, EnumT) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; EnumT = termcontrol::erase_line_mode]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:1>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string_helper(OutputIterator, std::index_sequence<__indices ...>, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; long unsigned int ...Is = {}; Ts = {termcontrol::erase_line_mode}]' at /bui>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string(OutputIterator, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; Ts = {termcontrol::erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hp>
    inlined from 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:513:58:
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:178:20: warning: writing 2 bytes into a region of size 0 [-Wstringop-overflow=]
  178 |             *--ptr = CharT(digits[index].first);
      |             ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp: In function 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]':
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:16: note: at offset -1 into destination object 'v' of size 16
  261 |     const auto v = detail::format_int<max_formatted_size_v<EnumT>>(
      |                ^
[18/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/file_entry.cpp.o
[19/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_chunk_hasher_mb.cpp.o
[20/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_chunk_hasher_sb.cpp.o
[21/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/magnet_uri.cpp.o
[22/96] Building CXX object CMakeFiles/torrenttools.dir/src/app_data.cpp.o
[23/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_piece_verifier.cpp.o
[24/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_piece_writer.cpp.o
[25/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_checksum_hasher.cpp.o
[26/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_chunk_hasher_mb.cpp.o
[27/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_chunk_hasher_sb.cpp.o
[28/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_piece_verifier.cpp.o
[29/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/metafile_serialization.cpp.o
[30/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/metafile.cpp.o
[31/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_piece_writer.cpp.o
[32/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v1_chunk_reader.cpp.o
[33/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/metafile_parsing.cpp.o
[34/96] Building CXX object external/dottorrent/CMakeFiles/dottorrent.dir/src/v2_chunk_reader.cpp.o
[35/96] Building CXX object CMakeFiles/torrenttools.dir/src/formatters.cpp.o
[36/96] Building CXX object CMakeFiles/torrenttools.dir/src/escape_binary_fields.cpp.o
[37/96] Building CXX object CMakeFiles/torrenttools.dir/src/magnet.cpp.o
[38/96] Building CXX object CMakeFiles/torrenttools.dir/src/indicator.cpp.o
[39/96] Building CXX object CMakeFiles/torrenttools.dir/src/main_app.cpp.o
[40/96] Building CXX object CMakeFiles/torrenttools.dir/src/pad.cpp.o
[41/96] Building CXX object CMakeFiles/torrenttools.dir/src/progress.cpp.o
[42/96] Linking CXX static library external/cliprogress/libcliprogress.a
[43/96] Linking CXX static library external/dottorrent/libdottorrent.a
[44/96] Building CXX object CMakeFiles/torrenttools.dir/src/common.cpp.o
[45/96] Building CXX object CMakeFiles/torrenttools.dir/src/argument_parsers.cpp.o
[46/96] Building CXX object CMakeFiles/torrenttools.dir/src/config_parser.cpp.o
[47/96] Building CXX object CMakeFiles/torrenttools.dir/src/tree_view.cpp.o
[48/96] Building CXX object CMakeFiles/torrenttools.dir/src/edit.cpp.o
[49/96] Building CXX object CMakeFiles/torrenttools.dir/external/cliprogress/src/application.cpp.o
[50/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_info.cpp.o
[51/96] Building CXX object CMakeFiles/torrenttools.dir/external/cliprogress/src/widget.cpp.o
In file included from /build/torrenttools/external/termcontrol/include/termcontrol/detail/control_sequence.hpp:15,
                 from /build/torrenttools/external/termcontrol/include/termcontrol/termcontrol.hpp:5,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/events/event.hpp:4,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/application.hpp:8,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/widget.hpp:13,
                 from /build/torrenttools/external/cliprogress/src/widget.cpp:2:
In member function 'constexpr CharT* termcontrol::detail::format_int<N, CharT>::format_decimal(long long unsigned int) [with long unsigned int N = 1; CharT = char]',
    inlined from 'constexpr termcontrol::detail::format_int<N, CharT>::format_int(uint8_t) [with long unsigned int N = 1; CharT = char]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:119:45,
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter(OutputIterator, EnumT) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; EnumT = termcontrol::erase_line_mode]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:1>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string_helper(OutputIterator, std::index_sequence<__indices ...>, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; long unsigned int ...Is = {}; Ts = {termcontrol::erase_line_mode}]' at /bui>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string(OutputIterator, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; Ts = {termcontrol::erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hp>
    inlined from 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:513:58:
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:178:20: warning: writing 2 bytes into a region of size 0 [-Wstringop-overflow=]
  178 |             *--ptr = CharT(digits[index].first);
      |             ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp: In function 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]':
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:16: note: at offset -1 into destination object 'v' of size 16
  261 |     const auto v = detail::format_int<max_formatted_size_v<EnumT>>(
      |                ^
[52/96] Building CXX object CMakeFiles/torrenttools.dir/src/main.cpp.o
[53/96] Building CXX object CMakeFiles/torrenttools.dir/src/create.cpp.o
[54/96] Building CXX object CMakeFiles/torrenttools.dir/src/ls_colors.cpp.o
[55/96] Building CXX object CMakeFiles/torrenttools.dir/src/show.cpp.o
[56/96] Building CXX object CMakeFiles/torrenttools.dir/src/info.cpp.o
[57/96] Building CXX object CMakeFiles/torrenttools.dir/src/tracker_database.cpp.o
[58/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_tracker_database.cpp.o
[59/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/app_data.cpp.o
[60/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_utils.cpp.o
[61/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_ls_colors.cpp.o
In file included from /build/torrenttools/tests/test_ls_colors.cpp:3:
/build/torrenttools/include/ls_colors.hpp:32:1: warning: inline function 'std::pair<termcontrol::text_style, long unsigned int> detail::parse_color(std::string_view)' used but never defined
   32 | parse_color(std::string_view arguments);
      | ^~~~~~~~~~~
/build/torrenttools/include/ls_colors.hpp:38:1: warning: inline function 'std::map<std::__cxx11::basic_string<char>, termcontrol::text_style> detail::parse_ls_colors(std::string_view)' used but never defined
   38 | parse_ls_colors(std::string_view ls_colors);
      | ^~~~~~~~~~~~~~~
[62/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_file_matcher.cpp.o
[63/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_tree_view.cpp.o
[64/96] Building CXX object CMakeFiles/torrenttools.dir/src/verify.cpp.o
[65/96] Building CXX object CMakeFiles/torrenttools.dir/src/profile.cpp.o
[66/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/main.cpp.o
[67/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_profile.cpp.o
[68/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/formatters.cpp.o
[69/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/escape_binary_fields.cpp.o
[70/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_verify.cpp.o
[71/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_magnet.cpp.o
[72/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/common.cpp.o
[73/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_pad.cpp.o
[74/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/argument_parsers.cpp.o
[75/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/main_app.cpp.o
[76/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/config_parser.cpp.o
[77/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_show.cpp.o
[78/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/create.cpp.o
[79/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/indicator.cpp.o
[80/96] Linking CXX executable torrenttools
[81/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/external/cliprogress/src/application.cpp.o
[82/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_edit.cpp.o
[83/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/edit.cpp.o
[84/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/ls_colors.cpp.o
[85/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/magnet.cpp.o
[86/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/progress.cpp.o
[87/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/external/cliprogress/src/widget.cpp.o
In file included from /build/torrenttools/external/termcontrol/include/termcontrol/detail/control_sequence.hpp:15,
                 from /build/torrenttools/external/termcontrol/include/termcontrol/termcontrol.hpp:5,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/events/event.hpp:4,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/application.hpp:8,
                 from /build/torrenttools/external/cliprogress/include/cliprogressbar/widget.hpp:13,
                 from /build/torrenttools/external/cliprogress/src/widget.cpp:2:
In member function 'constexpr CharT* termcontrol::detail::format_int<N, CharT>::format_decimal(long long unsigned int) [with long unsigned int N = 1; CharT = char]',
    inlined from 'constexpr termcontrol::detail::format_int<N, CharT>::format_int(uint8_t) [with long unsigned int N = 1; CharT = char]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:119:45,
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter(OutputIterator, EnumT) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; EnumT = termcontrol::erase_line_mode]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:1>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string_helper(OutputIterator, std::index_sequence<__indices ...>, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; long unsigned int ...Is = {}; Ts = {termcontrol::erase_line_mode}]' at /bui>
    inlined from 'constexpr OutputIterator termcontrol::detail::format_parameter_string(OutputIterator, Ts ...) [with OutputIterator = std::back_insert_iterator<std::__cxx11::basic_string<char> >; Ts = {termcontrol::erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hp>
    inlined from 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]' at /build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:513:58:
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:178:20: warning: writing 2 bytes into a region of size 0 [-Wstringop-overflow=]
  178 |             *--ptr = CharT(digits[index].first);
      |             ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp: In function 'std::string termcontrol::format(Ts ...) [with Def = detail::basic_control_sequence_definition<'K', erase_line_mode>; Ts = {erase_line_mode}]':
/build/torrenttools/external/termcontrol/include/termcontrol/detail/format.hpp:261:16: note: at offset -1 into destination object 'v' of size 16
  261 |     const auto v = detail::format_int<max_formatted_size_v<EnumT>>(
      |                ^
[88/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/pad.cpp.o
[89/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/test_create.cpp.o
[90/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/tree_view.cpp.o
[91/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/info.cpp.o
[92/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/profile.cpp.o
[93/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/tracker_database.cpp.o
[94/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/show.cpp.o
[95/96] Building CXX object tests/CMakeFiles/torrenttools-tests.dir/__/src/verify.cpp.o
[96/96] Linking CXX executable tests/torrenttools-tests
buildPhase completed in 1 minutes 35 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j16 test
[0/1] Running tests...
Test project /build/torrenttools/build
      Start  1: profile parsing
      Start  2: create profile parsing
      Start  3: edit profile parsing
      Start  4: test create app argument parsing
      Start  5: test create app: target
      Start  6: test create app: announce-url
      Start  7: test create app: announce-group
      Start  8: test create app: source tag
      Start  9: test create app: web-seeds
      Start 10: test create app: http-seeds
      Start 11: test create app: dht-nodes
      Start 12: test create app: private flag
      Start 13: test create app: creation-date
      Start 14: test create app: created-by
      Start 15: test create app: comment
      Start 16: test create app: io-block-size
 1/69 Test  #1: profile parsing .........................   Passed    0.03 sec
 2/69 Test  #2: create profile parsing ..................   Passed    0.03 sec
 3/69 Test  #3: edit profile parsing ....................   Passed    0.03 sec
      Start 17: test create app: protocol
      Start 18: test create app: similar torrents
      Start 19: test create app: collection
 4/69 Test #16: test create app: io-block-size ..........   Passed    0.07 sec
      Start 20: test create app: cross-seeding
 5/69 Test  #4: test create app argument parsing ........***Failed    0.10 sec
Filters: test create app argument parsing

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
torrenttools-tests is a Catch v2.13.10 host application.
Run with -? for options

-------------------------------------------------------------------------------
test create app argument parsing
  test announce option
  multiple tiers
-------------------------------------------------------------------------------
/build/torrenttools/tests/test_create.cpp:61
...............................................................................

/build/torrenttools/tests/test_create.cpp:68: FAILED:
  CHECK( create_options.announce_list.at(1)==std::vector{{tracker2, tracker3}} )
with expansion:
  { "https://test2.com/announce.php https://test3.com/announce.php]" }
  ==
  { "https://test2.com/announce.php", "https://test3.com/announce.php" }

-------------------------------------------------------------------------------
test create app argument parsing
  include
  single value given
-------------------------------------------------------------------------------
/build/torrenttools/tests/test_create.cpp:369
...............................................................................

/build/torrenttools/tests/test_create.cpp:371: FAILED:
explicitly with message:
  unrecognized escape sequence \. in .*\.git.*

-------------------------------------------------------------------------------
test create app argument parsing
  include
  multiple values given
-------------------------------------------------------------------------------
/build/torrenttools/tests/test_create.cpp:375
...............................................................................

/build/torrenttools/tests/test_create.cpp:377: FAILED:
explicitly with message:
  unrecognized escape sequence \. in *.\.git.*

-------------------------------------------------------------------------------
test create app argument parsing
  exclude
  multiple values given
-------------------------------------------------------------------------------
/build/torrenttools/tests/test_create.cpp:396
...............................................................................

/build/torrenttools/tests/test_create.cpp:398: FAILED:
explicitly with message:
  unrecognized escape sequence \. in *.\.git.*

===============================================================================
test cases:   1 |   0 passed | 1 failed
assertions: 132 | 128 passed | 4 failed


      Start 21: test edit app argument parsing
 6/69 Test #21: test edit app argument parsing ..........***Failed    0.01 sec
Filters: test edit app argument parsing

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
torrenttools-tests is a Catch v2.13.10 host application.
Run with -? for options

-------------------------------------------------------------------------------
test edit app argument parsing
  test announce option
  multiple tiers
-------------------------------------------------------------------------------
/build/torrenttools/tests/test_edit.cpp:69
...............................................................................

/build/torrenttools/tests/test_edit.cpp:76: FAILED:
  CHECK( edit_options.announce_list->at(1) == std::vector{{tracker2, tracker3}} )
with expansion:
  { "https://test2.com/announce.php https://test3.com/announce.php]" }
  ==
  { "https://test2.com/announce.php", "https://test3.com/announce.php" }

===============================================================================
test cases:  1 |  0 passed | 1 failed
assertions: 66 | 65 passed | 1 failed


      Start 22: test edit announce
 7/69 Test #22: test edit announce ......................   Passed    0.01 sec
      Start 23: test edit announce-group
 8/69 Test #23: test edit announce-group ................   Passed    0.01 sec
      Start 24: test edit web-seeds
 9/69 Test #24: test edit web-seeds .....................   Passed    0.01 sec
      Start 25: test edit http-seeds
10/69 Test #25: test edit http-seeds ....................   Passed    0.01 sec
      Start 26: test edit dht-nodes
11/69 Test #26: test edit dht-nodes .....................   Passed    0.01 sec
      Start 27: test edit comment
12/69 Test #27: test edit comment .......................   Passed    0.01 sec
      Start 28: test edit private
13/69 Test #28: test edit private .......................   Passed    0.01 sec
      Start 29: test edit source
14/69 Test #29: test edit source ........................   Passed    0.01 sec
      Start 30: test edit name
15/69 Test #30: test edit name ..........................   Passed    0.01 sec
      Start 31: test edit creation-date
16/69 Test #31: test edit creation-date .................   Passed    0.01 sec
      Start 32: test edit created-by
17/69 Test #32: test edit created-by ....................   Passed    0.01 sec
      Start 33: test edit similar torrents
18/69 Test #33: test edit similar torrents ..............   Passed    0.01 sec
      Start 34: test edit collections
19/69 Test #34: test edit collections ...................   Passed    0.01 sec
      Start 35: test edit app: cross-seeding
20/69 Test #35: test edit app: cross-seeding ............   Passed    0.01 sec
      Start 36: Test verify app argument parsing
21/69 Test  #6: test create app: announce-url ...........   Passed    0.29 sec
22/69 Test  #8: test create app: source tag .............   Passed    0.28 sec
      Start 37: test verify app: v1 torrent
      Start 38: test verify app: v2 torrent
23/69 Test  #9: test create app: web-seeds ..............   Passed    0.29 sec
      Start 39: test file_matcher
24/69 Test #10: test create app: http-seeds .............   Passed    0.29 sec
      Start 40: test magnet app argument parsing
25/69 Test #11: test create app: dht-nodes ..............   Passed    0.29 sec
      Start 41: test magnet command
26/69 Test #36: Test verify app argument parsing ........   Passed    0.01 sec
      Start 42: test pad app argument parsing
27/69 Test #40: test magnet app argument parsing ........   Passed    0.01 sec
      Start 43: test pad app
28/69 Test #39: test file_matcher .......................   Passed    0.01 sec
      Start 44: test show app argument parsing
29/69 Test #42: test pad app argument parsing ...........   Passed    0.01 sec
      Start 45: test show announce
30/69 Test #43: test pad app ............................   Passed    0.01 sec
      Start 46: test show protocol
31/69 Test #41: test magnet command .....................   Passed    0.02 sec
      Start 47: test show infohash
32/69 Test #44: test show app argument parsing ..........   Passed    0.01 sec
      Start 48: test show piece-size
33/69 Test #46: test show protocol ......................   Passed    0.01 sec
      Start 49: test show piece-count
34/69 Test #48: test show piece-size ....................   Passed    0.01 sec
      Start 50: test show size
35/69 Test #47: test show infohash ......................   Passed    0.01 sec
      Start 51: test show created-by
36/69 Test #49: test show piece-count ...................   Passed    0.01 sec
      Start 52: test show creation date
37/69 Test #50: test show size ..........................   Passed    0.01 sec
      Start 53: test show private
38/69 Test #45: test show announce ......................   Passed    0.04 sec
39/69 Test #52: test show creation date .................   Passed    0.01 sec
      Start 54: test show name
      Start 55: test show comment
40/69 Test #53: test show private .......................   Passed    0.01 sec
      Start 56: test show source
41/69 Test #51: test show created-by ....................   Passed    0.03 sec
      Start 57: test show query
42/69 Test #54: test show name ..........................   Passed    0.01 sec
      Start 58: test show files
43/69 Test #56: test show source ........................   Passed    0.01 sec
      Start 59: test show dht-nodes
44/69 Test #57: test show query .........................   Passed    0.01 sec
      Start 60: test show http-seeds
45/69 Test #58: test show files .........................   Passed    0.01 sec
      Start 61: test show web-seeds
46/69 Test #59: test show dht-nodes .....................   Passed    0.01 sec
      Start 62: test show similar-torrents
47/69 Test #55: test show comment .......................   Passed    0.03 sec
      Start 63: test show collections
48/69 Test #60: test show http-seeds ....................   Passed    0.01 sec
      Start 64: test show checksums
49/69 Test #62: test show similar-torrents ..............   Passed    0.01 sec
      Start 65: test trackers
50/69 Test #61: test show web-seeds .....................   Passed    0.01 sec
      Start 66: test tree_index
51/69 Test #63: test show collections ...................   Passed    0.01 sec
      Start 67: test parse_file ls_colors
52/69 Test #64: test show checksums .....................   Passed    0.01 sec
      Start 68: test parse_color
53/69 Test #65: test trackers ...........................   Passed    0.01 sec
54/69 Test #66: test tree_index .........................   Passed    0.01 sec
      Start 69: test parse_ls_colors - 256 bit colors
55/69 Test #67: test parse_file ls_colors ...............   Passed    0.01 sec
56/69 Test #68: test parse_color ........................   Passed    0.01 sec
57/69 Test #69: test parse_ls_colors - 256 bit colors ...   Passed    0.01 sec
58/69 Test  #7: test create app: announce-group .........   Passed    0.56 sec
59/69 Test #14: test create app: created-by .............   Passed    0.55 sec
60/69 Test #12: test create app: private flag ...........   Passed    0.55 sec
61/69 Test #15: test create app: comment ................   Passed    0.56 sec
62/69 Test  #5: test create app: target .................   Passed    0.57 sec
63/69 Test #13: test create app: creation-date ..........   Passed    0.56 sec
64/69 Test #19: test create app: collection .............   Passed    0.56 sec
65/69 Test #20: test create app: cross-seeding ..........   Passed    0.56 sec
66/69 Test #17: test create app: protocol ...............   Passed    0.84 sec
67/69 Test #18: test create app: similar torrents .......   Passed    0.84 sec
68/69 Test #37: test verify app: v1 torrent .............   Passed    1.03 sec
69/69 Test #38: test verify app: v2 torrent .............   Passed    1.03 sec

97% tests passed, 2 tests failed out of 69

Total Test time (real) =   1.33 sec

The following tests FAILED:
          4 - test create app argument parsing (Failed)
         21 - test edit app argument parsing (Failed)
Errors while running CTest
FAILED: CMakeFiles/test.util 
cd /build/torrenttools/build && /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.
```
## Additional context
None

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@azahi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371332
