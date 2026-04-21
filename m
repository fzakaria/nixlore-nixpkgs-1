From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix dylib rpath on darwin
Date: Tue, 21 Apr 2026 14:18:34 +0000
Message-ID: <413053.c4289259161@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053#issuecomment-4289259161
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413053`
Commit: `336b25b02980a9494199a218afa435ce939d881f`

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 13 packages failed to build:

- alttab
- arftracksat
- i3-balance-workspace
- i3-balance-workspace.dist
- i3a
- i3a.dist
- kitti3
- kitti3.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- sway-contrib.inactive-windows-transparency

  :white_check_mark: 33 packages built:

- fox
- freeglut
- freeglut.dev
- mesa (libGLX)
- mesa.dev (libGLX.dev)
- magic-vlsi
- mesa_glu
- mesa_glu.dev
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.sphinxcontrib-wavedrom.dist
- python313Packages.xcffib
- python313Packages.xcffib.dist
- python313Packages.xpybutil
- python313Packages.xpybutil.dist
- python313Packages.xvfbwrapper
- python313Packages.xvfbwrapper.dist
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.sphinxcontrib-wavedrom.dist
- python314Packages.xcffib
- python314Packages.xcffib.dist
- python314Packages.xpybutil
- python314Packages.xpybutil.dist
- python314Packages.xvfbwrapper
- python314Packages.xvfbwrapper.dist
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- unixbench
- xf86-video-nested
- xinit
- xorg-server
- xorg-server.dev
- xquartz
- xvfb

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 13 packages failed to build:

- alttab
- arftracksat
- i3-balance-workspace
- i3-balance-workspace.dist
- i3a
- i3a.dist
- kitti3
- kitti3.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- sway-contrib.inactive-windows-transparency

  :white_check_mark: 33 packages built:

- fox
- freeglut
- freeglut.dev
- mesa (libGLX)
- mesa.dev (libGLX.dev)
- magic-vlsi
- mesa_glu
- mesa_glu.dev
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.sphinxcontrib-wavedrom.dist
- python313Packages.xcffib
- python313Packages.xcffib.dist
- python313Packages.xpybutil
- python313Packages.xpybutil.dist
- python313Packages.xvfbwrapper
- python313Packages.xvfbwrapper.dist
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.sphinxcontrib-wavedrom.dist
- python314Packages.xcffib
- python314Packages.xcffib.dist
- python314Packages.xpybutil
- python314Packages.xpybutil.dist
- python314Packages.xvfbwrapper
- python314Packages.xvfbwrapper.dist
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- unixbench
- xf86-video-nested
- xinit
- xorg-server
- xorg-server.dev
- xquartz
- xvfb

---

Error logs: `x86_64-darwin`

alttab
<pre>============================================================================
Testsuite summary for alttab 1.7.1
============================================================================
# TOTAL: 3
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 2
============================================================================
See test/test-suite.log for debugging.
============================================================================
make[3]: *** [Makefile:494: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-25916-1206539809/source/test&#x27;
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-25916-1206539809/source/test&#x27;
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-25916-1206539809/source/test&#x27;
make: *** [Makefile:374: check-recursive] Error 1</pre>

arftracksat
<pre>In file included from /nix/var/nix/builds/nix-25916-1206539794/source/representation/asset_loader.cpp:1:
/nix/var/nix/builds/nix-25916-1206539794/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
/nix/var/nix/builds/nix-25916-1206539794/source/representation/graphics.cpp:4:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    4 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:247: CMakeFiles/arftracksat.dir/representation/graphics.cpp.o] Error 1
In file included from /nix/var/nix/builds/nix-25916-1206539794/source/representation/graphic_util.cpp:4:
In file included from /nix/var/nix/builds/nix-25916-1206539794/source/representation/graphic_util.hpp:5:
/nix/var/nix/builds/nix-25916-1206539794/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:233: CMakeFiles/arftracksat.dir/representation/graphic_util.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:219: CMakeFiles/arftracksat.dir/representation/asset_loader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/arftracksat.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

python313Packages.i3ipc
<pre>                       ^^^^^^^^^^^^^^^^^^^^^^
E           json.decoder.JSONDecodeError: Unterminated string starting at: line 1 column 8177 (char 8176)

/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/lib/python3.13/json/decoder.py:361: JSONDecodeError
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 8179 (...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions - Failed: Timeout (&gt;5.0s) from pytest-timeout.
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
============ 6 failed, 15 passed, 4 deselected, 8 errors in 11.41s =============</pre>

python314Packages.i3ipc
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 8179 (...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Expecting property name enclosed in double qu...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Expecting property name enclosed in double qu...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
====== 6 failed, 16 passed, 4 deselected, 15 warnings, 7 errors in 3.96s =======</pre>

---

Error logs: `aarch64-darwin`

alttab
<pre>============================================================================
Testsuite summary for alttab 1.7.1
============================================================================
# TOTAL: 2
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 2
============================================================================
See test/test-suite.log for debugging.
============================================================================
make[3]: *** [Makefile:494: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-44928-2913735826/source/test&#x27;
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-44928-2913735826/source/test&#x27;
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-44928-2913735826/source/test&#x27;
make: *** [Makefile:374: check-recursive] Error 1</pre>

arftracksat
<pre>In file included from /nix/var/nix/builds/nix-34910-2996205369/source/representation/legacy_gl_ui/legacy_gl_ui.cpp:5:
In file included from /nix/var/nix/builds/nix-34910-2996205369/source/representation/legacy_gl_ui/../graphic_util.hpp:5:
/nix/var/nix/builds/nix-34910-2996205369/source/representation/legacy_gl_ui/../asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:205: CMakeFiles/arftracksat.dir/representation/legacy_gl_ui/legacy_gl_ui.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:247: CMakeFiles/arftracksat.dir/representation/graphics.cpp.o] Error 1
In file included from /nix/var/nix/builds/nix-34910-2996205369/source/representation/graphic_util.cpp:4:
In file included from /nix/var/nix/builds/nix-34910-2996205369/source/representation/graphic_util.hpp:5:
/nix/var/nix/builds/nix-34910-2996205369/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:233: CMakeFiles/arftracksat.dir/representation/graphic_util.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:219: CMakeFiles/arftracksat.dir/representation/asset_loader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/arftracksat.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

python313Packages.i3ipc
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Expecting property name enclosed in double qu...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 8179 (...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Expecting property name enclosed in double qu...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 8179 (...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
======= 6 failed, 16 passed, 4 deselected, 1 warning, 7 errors in 2.64s ========</pre>

python314Packages.i3ipc
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Expecting &#x27;:&#x27; delimiter: line 1 column 8179 (...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Expecting value: line 1 column 8179 (char 8178)
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Expecting &#x27;:&#x27; delimiter: line 1 column 8179 (...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
====== 6 failed, 16 passed, 4 deselected, 15 warnings, 7 errors in 2.62s =======</pre>
