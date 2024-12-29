From: "ShivanshuKantPrasad" <ShivanshuKantPrasad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rofi-file-browser
Date: Sun, 29 Dec 2024 10:26:57 +0000
Message-ID: <369063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369063
X-GitHub-Login: ShivanshuKantPrasad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:
```bash
nix profile install "github:nixos/nixpkgs/master#rofi-file-browser"
```
## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1cqll9113v909rxl08s0pq50a0mhcxws-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation rofi-file-browser-extended-1.3.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './CMakeLists.txt')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_>
CMake Deprecation Warning at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for one of the modules 'glib-2.0'
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for one of the modules 'cairo'
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Looking for FTW_ACTIONRETVAL
-- Looking for FTW_ACTIONRETVAL - found
-- Configuring done (1.1s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[ 44%] Building C object CMakeFiles/filebrowser.dir/src/filebrowser.c.o
[ 44%] Building C object CMakeFiles/filebrowser.dir/src/files.c.o
[ 44%] Packing manpage
[ 55%] Building C object CMakeFiles/filebrowser.dir/src/icons.c.o
[ 55%] Building C object CMakeFiles/filebrowser.dir/src/cmds.c.o
[ 66%] Building C object CMakeFiles/filebrowser.dir/src/keys.c.o
[ 77%] Building C object CMakeFiles/filebrowser.dir/src/options.c.o
[ 88%] Building C object CMakeFiles/filebrowser.dir/src/util.c.o
[ 88%] Built target manpage
/build/source/src/cmds.c: In function 'search_path_for_cmds':
/build/source/src/cmds.c:118:5: warning: 'g_qsort_with_data' is deprecated: Use 'g_sort_array' instead [-Wdeprecated-declarations]
  118 |     g_qsort_with_data ( cmds, num_cmds, sizeof ( FBCmd ), compare_cmds, NULL );
      |     ^~~~~~~~~~~~~~~~~
In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:71,
                 from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gmodule.h:30,
                 from /build/source/src/cmds.c:1:
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gqsort.h:39:6: note: declared here
   39 | void g_qsort_with_data (gconstpointer    pbase,
      |      ^~~~~~~~~~~~~~~~~
/build/source/src/files.c: In function 'load_files':
/build/source/src/files.c:145:13: warning: 'g_qsort_with_data' is deprecated: Use 'g_sort_array' instead [-Wdeprecated-declarations]
  145 |             g_qsort_with_data ( sort_files, num_sort_files, sizeof ( FBFile ), compare_files_depth_type, NULL );
      |             ^~~~~~~~~~~~~~~~~
In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:71,
                 from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gmodule.h:30,
                 from /build/source/src/files.c:3:
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gqsort.h:39:6: note: declared here
   39 | void g_qsort_with_data (gconstpointer    pbase,
      |      ^~~~~~~~~~~~~~~~~
/build/source/src/files.c:147:13: warning: 'g_qsort_with_data' is deprecated: Use 'g_sort_array' instead [-Wdeprecated-declarations]
  147 |             g_qsort_with_data ( sort_files, num_sort_files, sizeof ( FBFile ), compare_files_type, NULL );
      |             ^~~~~~~~~~~~~~~~~
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gqsort.h:39:6: note: declared here
   39 | void g_qsort_with_data (gconstpointer    pbase,
      |      ^~~~~~~~~~~~~~~~~
/build/source/src/files.c:151:13: warning: 'g_qsort_with_data' is deprecated: Use 'g_sort_array' instead [-Wdeprecated-declarations]
  151 |             g_qsort_with_data ( sort_files, num_sort_files, sizeof ( FBFile ), compare_files_depth, NULL );
      |             ^~~~~~~~~~~~~~~~~
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gqsort.h:39:6: note: declared here
   39 | void g_qsort_with_data (gconstpointer    pbase,
      |      ^~~~~~~~~~~~~~~~~
/build/source/src/files.c:153:13: warning: 'g_qsort_with_data' is deprecated: Use 'g_sort_array' instead [-Wdeprecated-declarations]
  153 |             g_qsort_with_data ( sort_files, num_sort_files, sizeof ( FBFile ), compare_files, NULL );
      |             ^~~~~~~~~~~~~~~~~
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gqsort.h:39:6: note: declared here
   39 | void g_qsort_with_data (gconstpointer    pbase,
      |      ^~~~~~~~~~~~~~~~~
/build/source/src/files.c: In function 'match_glob_patterns':
/build/source/src/files.c:170:9: warning: 'g_pattern_match' is deprecated: Use 'g_pattern_spec_match' instead [-Wdeprecated-declarations]
  170 |         if ( g_pattern_match ( fd->exclude_patterns[i], len, basename, NULL ) ) {
      |         ^~
In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:68:
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gpattern.h:52:15: note: declared here
   52 | gboolean      g_pattern_match          (GPatternSpec *pspec,
      |               ^~~~~~~~~~~~~~~
/build/source/src/filebrowser.c:380:27: error: initialization of 'cairo_surface_t * (*)(const Mode *, unsigned int,  unsigned int)' {aka 'struct _cairo_surface * (*)(const struct rofi_mode >
  380 |     ._get_icon          = file_browser_get_icon,
      |                           ^~~~~~~~~~~~~~~~~~~~~
/build/source/src/filebrowser.c:380:27: note: (near initialization for 'mode._get_icon')
make[2]: *** [CMakeFiles/filebrowser.dir/build.make:90: CMakeFiles/filebrowser.dir/src/filebrowser.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:85: CMakeFiles/filebrowser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@jluttine

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369063
