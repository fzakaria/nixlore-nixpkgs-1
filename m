From: "ixhbinphoenix" <ixhbinphoenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pysdl2
Date: Wed, 07 May 2025 21:02:34 +0000
Message-ID: <405057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405057
X-GitHub-Login: ixhbinphoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. add `tauon` to your `environment.systemPackages`
2. rebuild
3. Experience build failure in python312Packages.pysdl2

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
/nix/store/m2s2d976c0hfi1zfhpr7v6ak72rn0sd8-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2b67m4gq70hhyp679ka1f86ip5p6jsfi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/setup.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/0iz52d5pr49bd1cyy8aadfcfdzniia2y-PySDL2-dll.patch
patching file sdl2/dll.py
patching file sdl2/sdlgfx.py
patching file sdl2/sdlimage.py
patching file sdl2/sdlmixer.py
patching file sdl2/sdlttf.py
Hunk #1 succeeded at 46 (offset 5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/hczj5i2mxr3lzpz06hy7rrx4ppjjh1w6-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: Public Domain
        License :: OSI Approved :: zlib/libpng License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating PySDL2.egg-info
writing PySDL2.egg-info/PKG-INFO
writing dependency_links to PySDL2.egg-info/dependency_links.txt
writing top-level names to PySDL2.egg-info/top_level.txt
writing manifest file 'PySDL2.egg-info/SOURCES.txt'
reading manifest file 'PySDL2.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no directories found matching 'util'
warning: no files found matching '*.bat'
warning: no files found matching 'Makefile'
warning: no files found matching '*.rst'
no previously-included directories found matching 'doc/html'
no previously-included directories found matching 'doc/python.inv'
adding license file 'COPYING.txt'
adding license file 'AUTHORS.txt'
writing manifest file 'PySDL2.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/hczj5i2mxr3lzpz06hy7rrx4ppjjh1w6-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: Public Domain
        License :: OSI Approved :: zlib/libpng License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/sdl2
copying sdl2/misc.py -> build/lib/sdl2
copying sdl2/render.py -> build/lib/sdl2
copying sdl2/power.py -> build/lib/sdl2
copying sdl2/loadso.py -> build/lib/sdl2
copying sdl2/sdlttf.py -> build/lib/sdl2
copying sdl2/events.py -> build/lib/sdl2
copying sdl2/guid.py -> build/lib/sdl2
copying sdl2/sensor.py -> build/lib/sdl2
copying sdl2/timer.py -> build/lib/sdl2
copying sdl2/touch.py -> build/lib/sdl2
copying sdl2/joystick.py -> build/lib/sdl2
copying sdl2/keyboard.py -> build/lib/sdl2
copying sdl2/gesture.py -> build/lib/sdl2
copying sdl2/video.py -> build/lib/sdl2
copying sdl2/syswm.py -> build/lib/sdl2
copying sdl2/__init__.py -> build/lib/sdl2
copying sdl2/blendmode.py -> build/lib/sdl2
copying sdl2/error.py -> build/lib/sdl2
copying sdl2/sdlimage.py -> build/lib/sdl2
copying sdl2/rwops.py -> build/lib/sdl2
copying sdl2/rect.py -> build/lib/sdl2
copying sdl2/hints.py -> build/lib/sdl2
copying sdl2/filesystem.py -> build/lib/sdl2
copying sdl2/version.py -> build/lib/sdl2
copying sdl2/platform.py -> build/lib/sdl2
copying sdl2/surface.py -> build/lib/sdl2
copying sdl2/metal.py -> build/lib/sdl2
copying sdl2/mouse.py -> build/lib/sdl2
copying sdl2/_sdl_init.py -> build/lib/sdl2
copying sdl2/pixels.py -> build/lib/sdl2
copying sdl2/audio.py -> build/lib/sdl2
copying sdl2/clipboard.py -> build/lib/sdl2
copying sdl2/keycode.py -> build/lib/sdl2
copying sdl2/gamecontroller.py -> build/lib/sdl2
copying sdl2/haptic.py -> build/lib/sdl2
copying sdl2/dll.py -> build/lib/sdl2
copying sdl2/messagebox.py -> build/lib/sdl2
copying sdl2/hidapi.py -> build/lib/sdl2
copying sdl2/endian.py -> build/lib/sdl2
copying sdl2/sdlgfx.py -> build/lib/sdl2
copying sdl2/log.py -> build/lib/sdl2
copying sdl2/stdinc.py -> build/lib/sdl2
copying sdl2/_internal.py -> build/lib/sdl2
copying sdl2/shape.py -> build/lib/sdl2
copying sdl2/locale.py -> build/lib/sdl2
copying sdl2/vulkan.py -> build/lib/sdl2
copying sdl2/sdlmixer.py -> build/lib/sdl2
copying sdl2/cpuinfo.py -> build/lib/sdl2
copying sdl2/scancode.py -> build/lib/sdl2
creating build/lib/sdl2/ext
copying sdl2/ext/bitmapfont.py -> build/lib/sdl2/ext
copying sdl2/ext/sprite.py -> build/lib/sdl2/ext
copying sdl2/ext/events.py -> build/lib/sdl2/ext
copying sdl2/ext/uisystem.py -> build/lib/sdl2/ext
copying sdl2/ext/common.py -> build/lib/sdl2/ext
copying sdl2/ext/particles.py -> build/lib/sdl2/ext
copying sdl2/ext/__init__.py -> build/lib/sdl2/ext
copying sdl2/ext/pixelaccess.py -> build/lib/sdl2/ext
copying sdl2/ext/colorpalettes.py -> build/lib/sdl2/ext
copying sdl2/ext/image.py -> build/lib/sdl2/ext
copying sdl2/ext/displays.py -> build/lib/sdl2/ext
copying sdl2/ext/renderer.py -> build/lib/sdl2/ext
copying sdl2/ext/color.py -> build/lib/sdl2/ext
copying sdl2/ext/surface.py -> build/lib/sdl2/ext
copying sdl2/ext/mouse.py -> build/lib/sdl2/ext
copying sdl2/ext/msgbox.py -> build/lib/sdl2/ext
copying sdl2/ext/draw.py -> build/lib/sdl2/ext
copying sdl2/ext/input.py -> build/lib/sdl2/ext
copying sdl2/ext/resources.py -> build/lib/sdl2/ext
copying sdl2/ext/compat.py -> build/lib/sdl2/ext
copying sdl2/ext/window.py -> build/lib/sdl2/ext
copying sdl2/ext/ebs.py -> build/lib/sdl2/ext
copying sdl2/ext/algorithms.py -> build/lib/sdl2/ext
copying sdl2/ext/spritesystem.py -> build/lib/sdl2/ext
copying sdl2/ext/ttf.py -> build/lib/sdl2/ext
copying sdl2/ext/err.py -> build/lib/sdl2/ext
copying sdl2/ext/array.py -> build/lib/sdl2/ext
creating build/lib/sdl2/test
copying sdl2/test/hidapi_test.py -> build/lib/sdl2/test
copying sdl2/test/touch_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_sprite_test.py -> build/lib/sdl2/test
copying sdl2/test/gamecontroller_test.py -> build/lib/sdl2/test
copying sdl2/test/rwops_test.py -> build/lib/sdl2/test
copying sdl2/test/blendmode_test.py -> build/lib/sdl2/test
copying sdl2/test/guid_test.py -> build/lib/sdl2/test
copying sdl2/test/log_test.py -> build/lib/sdl2/test
copying sdl2/test/rect_test.py -> build/lib/sdl2/test
copying sdl2/test/locale_test.py -> build/lib/sdl2/test
copying sdl2/test/joystick_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl_test.py -> build/lib/sdl2/test
copying sdl2/test/metal_test.py -> build/lib/sdl2/test
copying sdl2/test/cpuinfo_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_displays_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_input_test.py -> build/lib/sdl2/test
copying sdl2/test/sdlttf_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_font_test.py -> build/lib/sdl2/test
copying sdl2/test/timer_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_uisystem_test.py -> build/lib/sdl2/test
copying sdl2/test/platform_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_pixelaccess_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_window_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_particles_test.py -> build/lib/sdl2/test
copying sdl2/test/__init__.py -> build/lib/sdl2/test
copying sdl2/test/sensor_test.py -> build/lib/sdl2/test
copying sdl2/test/events_test.py -> build/lib/sdl2/test
copying sdl2/test/vulkan_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_renderer_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_color_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_ebs_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_surface_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_algorithms_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_msgbox_test.py -> build/lib/sdl2/test
copying sdl2/test/power_test.py -> build/lib/sdl2/test
copying sdl2/test/sdlmixer_test.py -> build/lib/sdl2/test
copying sdl2/test/hints_test.py -> build/lib/sdl2/test
copying sdl2/test/render_test.py -> build/lib/sdl2/test
copying sdl2/test/filesystem_test.py -> build/lib/sdl2/test
copying sdl2/test/audio_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_draw_test.py -> build/lib/sdl2/test
copying sdl2/test/video_test.py -> build/lib/sdl2/test
copying sdl2/test/version_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_resources_test.py -> build/lib/sdl2/test
copying sdl2/test/endian_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_array_test.py -> build/lib/sdl2/test
copying sdl2/test/mouse_test.py -> build/lib/sdl2/test
copying sdl2/test/pixels_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_image_test.py -> build/lib/sdl2/test
copying sdl2/test/shape_test.py -> build/lib/sdl2/test
copying sdl2/test/conftest.py -> build/lib/sdl2/test
copying sdl2/test/sdlgfx_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_mouse_test.py -> build/lib/sdl2/test
copying sdl2/test/error_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_events_test.py -> build/lib/sdl2/test
copying sdl2/test/keyboard_test.py -> build/lib/sdl2/test
copying sdl2/test/syswm_test.py -> build/lib/sdl2/test
copying sdl2/test/sdl2ext_spritesystem_test.py -> build/lib/sdl2/test
copying sdl2/test/sdlimage_test.py -> build/lib/sdl2/test
copying sdl2/test/clipboard_test.py -> build/lib/sdl2/test
copying sdl2/test/surface_test.py -> build/lib/sdl2/test
creating build/lib/sdl2/examples
copying examples/pong.py -> build/lib/sdl2/examples
copying examples/particles.py -> build/lib/sdl2/examples
copying examples/__init__.py -> build/lib/sdl2/examples
copying examples/pixelaccess.py -> build/lib/sdl2/examples
copying examples/opengl.py -> build/lib/sdl2/examples
copying examples/sdl2hello.py -> build/lib/sdl2/examples
copying examples/transfomations.py -> build/lib/sdl2/examples
copying examples/colorpalettes.py -> build/lib/sdl2/examples
copying examples/gfxdrawing.py -> build/lib/sdl2/examples
copying examples/gui.py -> build/lib/sdl2/examples
copying examples/draw.py -> build/lib/sdl2/examples
copying examples/ttf.py -> build/lib/sdl2/examples
copying examples/helloworld.py -> build/lib/sdl2/examples
creating build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.tif -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.lbm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.png -> build/lib/sdl2/test/resources
copying sdl2/test/resources/resources.tar.gz -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.xcf -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.webp -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.cur -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.jpg -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.gif -> build/lib/sdl2/test/resources
copying sdl2/test/resources/rwopstest.txt -> build/lib/sdl2/test/resources
copying sdl2/test/resources/animationtest.gif -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.pnm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/font.bmp -> build/lib/sdl2/test/resources
copying sdl2/test/resources/resources.zip -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.qoi -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.xpm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.pcx -> build/lib/sdl2/test/resources
copying sdl2/test/resources/tuffy.ttf -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.pbm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/animationtest.webp -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.svg -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.ppm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.tga -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.pgm -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.bmp -> build/lib/sdl2/test/resources
copying sdl2/test/resources/soundtest.mp3 -> build/lib/sdl2/test/resources
copying sdl2/test/resources/surfacetest.ico -> build/lib/sdl2/test/resources
creating build/lib/sdl2/examples/resources
copying examples/resources/star.png -> build/lib/sdl2/examples/resources
copying examples/resources/font.bmp -> build/lib/sdl2/examples/resources
copying examples/resources/tuffy.ttf -> build/lib/sdl2/examples/resources
copying examples/resources/hello.bmp -> build/lib/sdl2/examples/resources
copying examples/resources/button.bmp -> build/lib/sdl2/examples/resources
copying examples/resources/textentry.bmp -> build/lib/sdl2/examples/resources
copying examples/resources/circle.png -> build/lib/sdl2/examples/resources
copying examples/resources/square.png -> build/lib/sdl2/examples/resources
copying examples/resources/testimage.svg -> build/lib/sdl2/examples/resources
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/sdl2
copying build/lib/sdl2/misc.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/render.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/power.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/loadso.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/sdlttf.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/events.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/guid.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/sensor.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/timer.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/touch.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/joystick.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/keyboard.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/gesture.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/video.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/syswm.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/__init__.py -> build/bdist.linux-x86_64/wheel/./sdl2
creating build/bdist.linux-x86_64/wheel/sdl2/test
copying build/lib/sdl2/test/hidapi_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/touch_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_sprite_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/gamecontroller_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/rwops_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/blendmode_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/guid_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/log_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/rect_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/locale_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/joystick_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/metal_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/cpuinfo_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_displays_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_input_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdlttf_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_font_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/timer_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_uisystem_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/platform_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_pixelaccess_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_window_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_particles_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/__init__.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sensor_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/events_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/vulkan_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_renderer_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_color_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_ebs_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_surface_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_algorithms_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_msgbox_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/power_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdlmixer_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/hints_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/render_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/filesystem_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/audio_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_draw_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/video_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/version_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_resources_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/endian_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
creating build/bdist.linux-x86_64/wheel/sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.tif -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.lbm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.png -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/resources.tar.gz -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.xcf -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.webp -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.cur -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.jpg -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.gif -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/rwopstest.txt -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/animationtest.gif -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.pnm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/font.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/resources.zip -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.qoi -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.xpm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.pcx -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/tuffy.ttf -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.pbm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/animationtest.webp -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.svg -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.ppm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.tga -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.pgm -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/soundtest.mp3 -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/resources/surfacetest.ico -> build/bdist.linux-x86_64/wheel/./sdl2/test/resources
copying build/lib/sdl2/test/sdl2ext_array_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/mouse_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/pixels_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_image_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/shape_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/conftest.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdlgfx_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_mouse_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/error_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_events_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/keyboard_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/syswm_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdl2ext_spritesystem_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/sdlimage_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/clipboard_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
copying build/lib/sdl2/test/surface_test.py -> build/bdist.linux-x86_64/wheel/./sdl2/test
creating build/bdist.linux-x86_64/wheel/sdl2/examples
copying build/lib/sdl2/examples/pong.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/particles.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/__init__.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/pixelaccess.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/opengl.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/sdl2hello.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/transfomations.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/colorpalettes.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/gfxdrawing.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/gui.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
creating build/bdist.linux-x86_64/wheel/sdl2/examples/resources
copying build/lib/sdl2/examples/resources/star.png -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/font.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/tuffy.ttf -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/hello.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/button.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/textentry.bmp -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/circle.png -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/square.png -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/resources/testimage.svg -> build/bdist.linux-x86_64/wheel/./sdl2/examples/resources
copying build/lib/sdl2/examples/draw.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/ttf.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/examples/helloworld.py -> build/bdist.linux-x86_64/wheel/./sdl2/examples
copying build/lib/sdl2/blendmode.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/error.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/sdlimage.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/rwops.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/rect.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/hints.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/filesystem.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/version.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/platform.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/surface.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/metal.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/mouse.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/_sdl_init.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/pixels.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/audio.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/clipboard.py -> build/bdist.linux-x86_64/wheel/./sdl2
creating build/bdist.linux-x86_64/wheel/sdl2/ext
copying build/lib/sdl2/ext/bitmapfont.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/sprite.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/events.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/uisystem.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/common.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/particles.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/__init__.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/pixelaccess.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/colorpalettes.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/image.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/displays.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/renderer.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/color.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/surface.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/mouse.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/msgbox.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/draw.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/input.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/resources.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/compat.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/window.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/ebs.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/algorithms.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/spritesystem.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/ttf.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/err.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/ext/array.py -> build/bdist.linux-x86_64/wheel/./sdl2/ext
copying build/lib/sdl2/keycode.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/gamecontroller.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/haptic.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/dll.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/messagebox.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/hidapi.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/endian.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/sdlgfx.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/log.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/stdinc.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/_internal.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/shape.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/locale.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/vulkan.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/sdlmixer.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/cpuinfo.py -> build/bdist.linux-x86_64/wheel/./sdl2
copying build/lib/sdl2/scancode.py -> build/bdist.linux-x86_64/wheel/./sdl2
running install_egg_info
running egg_info
writing PySDL2.egg-info/PKG-INFO
writing dependency_links to PySDL2.egg-info/dependency_links.txt
writing top-level names to PySDL2.egg-info/top_level.txt
reading manifest file 'PySDL2.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no directories found matching 'util'
warning: no files found matching '*.bat'
warning: no files found matching 'Makefile'
warning: no files found matching '*.rst'
no previously-included directories found matching 'doc/html'
no previously-included directories found matching 'doc/python.inv'
adding license file 'COPYING.txt'
adding license file 'AUTHORS.txt'
writing manifest file 'PySDL2.egg-info/SOURCES.txt'
Copying PySDL2.egg-info to build/bdist.linux-x86_64/wheel/./PySDL2-0.9.18a1-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pysdl2-0.9.18a1.dist-info/WHEEL
creating '/build/source/dist/.tmp-zo1ph7ou/pysdl2-0.9.18a1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pysdl2-0.9.18a1.dist-info/licenses/AUTHORS.txt'
adding 'pysdl2-0.9.18a1.dist-info/licenses/COPYING.txt'
adding 'sdl2/__init__.py'
adding 'sdl2/_internal.py'
adding 'sdl2/_sdl_init.py'
adding 'sdl2/audio.py'
adding 'sdl2/blendmode.py'
adding 'sdl2/clipboard.py'
adding 'sdl2/cpuinfo.py'
adding 'sdl2/dll.py'
adding 'sdl2/endian.py'
adding 'sdl2/error.py'
adding 'sdl2/events.py'
adding 'sdl2/filesystem.py'
adding 'sdl2/gamecontroller.py'
adding 'sdl2/gesture.py'
adding 'sdl2/guid.py'
adding 'sdl2/haptic.py'
adding 'sdl2/hidapi.py'
adding 'sdl2/hints.py'
adding 'sdl2/joystick.py'
adding 'sdl2/keyboard.py'
adding 'sdl2/keycode.py'
adding 'sdl2/loadso.py'
adding 'sdl2/locale.py'
adding 'sdl2/log.py'
adding 'sdl2/messagebox.py'
adding 'sdl2/metal.py'
adding 'sdl2/misc.py'
adding 'sdl2/mouse.py'
adding 'sdl2/pixels.py'
adding 'sdl2/platform.py'
adding 'sdl2/power.py'
adding 'sdl2/rect.py'
adding 'sdl2/render.py'
adding 'sdl2/rwops.py'
adding 'sdl2/scancode.py'
adding 'sdl2/sdlgfx.py'
adding 'sdl2/sdlimage.py'
adding 'sdl2/sdlmixer.py'
adding 'sdl2/sdlttf.py'
adding 'sdl2/sensor.py'
adding 'sdl2/shape.py'
adding 'sdl2/stdinc.py'
adding 'sdl2/surface.py'
adding 'sdl2/syswm.py'
adding 'sdl2/timer.py'
adding 'sdl2/touch.py'
adding 'sdl2/version.py'
adding 'sdl2/video.py'
adding 'sdl2/vulkan.py'
adding 'sdl2/examples/__init__.py'
adding 'sdl2/examples/colorpalettes.py'
adding 'sdl2/examples/draw.py'
adding 'sdl2/examples/gfxdrawing.py'
adding 'sdl2/examples/gui.py'
adding 'sdl2/examples/helloworld.py'
adding 'sdl2/examples/opengl.py'
adding 'sdl2/examples/particles.py'
adding 'sdl2/examples/pixelaccess.py'
adding 'sdl2/examples/pong.py'
adding 'sdl2/examples/sdl2hello.py'
adding 'sdl2/examples/transfomations.py'
adding 'sdl2/examples/ttf.py'
adding 'sdl2/examples/resources/button.bmp'
adding 'sdl2/examples/resources/circle.png'
adding 'sdl2/examples/resources/font.bmp'
adding 'sdl2/examples/resources/hello.bmp'
adding 'sdl2/examples/resources/square.png'
adding 'sdl2/examples/resources/star.png'
adding 'sdl2/examples/resources/testimage.svg'
adding 'sdl2/examples/resources/textentry.bmp'
adding 'sdl2/examples/resources/tuffy.ttf'
adding 'sdl2/ext/__init__.py'
adding 'sdl2/ext/algorithms.py'
adding 'sdl2/ext/array.py'
adding 'sdl2/ext/bitmapfont.py'
adding 'sdl2/ext/color.py'
adding 'sdl2/ext/colorpalettes.py'
adding 'sdl2/ext/common.py'
adding 'sdl2/ext/compat.py'
adding 'sdl2/ext/displays.py'
adding 'sdl2/ext/draw.py'
adding 'sdl2/ext/ebs.py'
adding 'sdl2/ext/err.py'
adding 'sdl2/ext/events.py'
adding 'sdl2/ext/image.py'
adding 'sdl2/ext/input.py'
adding 'sdl2/ext/mouse.py'
adding 'sdl2/ext/msgbox.py'
adding 'sdl2/ext/particles.py'
adding 'sdl2/ext/pixelaccess.py'
adding 'sdl2/ext/renderer.py'
adding 'sdl2/ext/resources.py'
adding 'sdl2/ext/sprite.py'
adding 'sdl2/ext/spritesystem.py'
adding 'sdl2/ext/surface.py'
adding 'sdl2/ext/ttf.py'
adding 'sdl2/ext/uisystem.py'
adding 'sdl2/ext/window.py'
adding 'sdl2/test/__init__.py'
adding 'sdl2/test/audio_test.py'
adding 'sdl2/test/blendmode_test.py'
adding 'sdl2/test/clipboard_test.py'
adding 'sdl2/test/conftest.py'
adding 'sdl2/test/cpuinfo_test.py'
adding 'sdl2/test/endian_test.py'
adding 'sdl2/test/error_test.py'
adding 'sdl2/test/events_test.py'
adding 'sdl2/test/filesystem_test.py'
adding 'sdl2/test/gamecontroller_test.py'
adding 'sdl2/test/guid_test.py'
adding 'sdl2/test/hidapi_test.py'
adding 'sdl2/test/hints_test.py'
adding 'sdl2/test/joystick_test.py'
adding 'sdl2/test/keyboard_test.py'
adding 'sdl2/test/locale_test.py'
adding 'sdl2/test/log_test.py'
adding 'sdl2/test/metal_test.py'
adding 'sdl2/test/mouse_test.py'
adding 'sdl2/test/pixels_test.py'
adding 'sdl2/test/platform_test.py'
adding 'sdl2/test/power_test.py'
adding 'sdl2/test/rect_test.py'
adding 'sdl2/test/render_test.py'
adding 'sdl2/test/rwops_test.py'
adding 'sdl2/test/sdl2ext_algorithms_test.py'
adding 'sdl2/test/sdl2ext_array_test.py'
adding 'sdl2/test/sdl2ext_color_test.py'
adding 'sdl2/test/sdl2ext_displays_test.py'
adding 'sdl2/test/sdl2ext_draw_test.py'
adding 'sdl2/test/sdl2ext_ebs_test.py'
adding 'sdl2/test/sdl2ext_events_test.py'
adding 'sdl2/test/sdl2ext_font_test.py'
adding 'sdl2/test/sdl2ext_image_test.py'
adding 'sdl2/test/sdl2ext_input_test.py'
adding 'sdl2/test/sdl2ext_mouse_test.py'
adding 'sdl2/test/sdl2ext_msgbox_test.py'
adding 'sdl2/test/sdl2ext_particles_test.py'
adding 'sdl2/test/sdl2ext_pixelaccess_test.py'
adding 'sdl2/test/sdl2ext_renderer_test.py'
adding 'sdl2/test/sdl2ext_resources_test.py'
adding 'sdl2/test/sdl2ext_sprite_test.py'
adding 'sdl2/test/sdl2ext_spritesystem_test.py'
adding 'sdl2/test/sdl2ext_surface_test.py'
adding 'sdl2/test/sdl2ext_test.py'
adding 'sdl2/test/sdl2ext_uisystem_test.py'
adding 'sdl2/test/sdl2ext_window_test.py'
adding 'sdl2/test/sdl_test.py'
adding 'sdl2/test/sdlgfx_test.py'
adding 'sdl2/test/sdlimage_test.py'
adding 'sdl2/test/sdlmixer_test.py'
adding 'sdl2/test/sdlttf_test.py'
adding 'sdl2/test/sensor_test.py'
adding 'sdl2/test/shape_test.py'
adding 'sdl2/test/surface_test.py'
adding 'sdl2/test/syswm_test.py'
adding 'sdl2/test/timer_test.py'
adding 'sdl2/test/touch_test.py'
adding 'sdl2/test/version_test.py'
adding 'sdl2/test/video_test.py'
adding 'sdl2/test/vulkan_test.py'
adding 'sdl2/test/resources/animationtest.gif'
adding 'sdl2/test/resources/animationtest.webp'
adding 'sdl2/test/resources/font.bmp'
adding 'sdl2/test/resources/resources.tar.gz'
adding 'sdl2/test/resources/resources.zip'
adding 'sdl2/test/resources/rwopstest.txt'
adding 'sdl2/test/resources/soundtest.mp3'
adding 'sdl2/test/resources/surfacetest.bmp'
adding 'sdl2/test/resources/surfacetest.cur'
adding 'sdl2/test/resources/surfacetest.gif'
adding 'sdl2/test/resources/surfacetest.ico'
adding 'sdl2/test/resources/surfacetest.jpg'
adding 'sdl2/test/resources/surfacetest.lbm'
adding 'sdl2/test/resources/surfacetest.pbm'
adding 'sdl2/test/resources/surfacetest.pcx'
adding 'sdl2/test/resources/surfacetest.pgm'
adding 'sdl2/test/resources/surfacetest.png'
adding 'sdl2/test/resources/surfacetest.pnm'
adding 'sdl2/test/resources/surfacetest.ppm'
adding 'sdl2/test/resources/surfacetest.qoi'
adding 'sdl2/test/resources/surfacetest.svg'
adding 'sdl2/test/resources/surfacetest.tga'
adding 'sdl2/test/resources/surfacetest.tif'
adding 'sdl2/test/resources/surfacetest.webp'
adding 'sdl2/test/resources/surfacetest.xcf'
adding 'sdl2/test/resources/surfacetest.xpm'
adding 'sdl2/test/resources/tuffy.ttf'
adding 'pysdl2-0.9.18a1.dist-info/METADATA'
adding 'pysdl2-0.9.18a1.dist-info/WHEEL'
adding 'pysdl2-0.9.18a1.dist-info/top_level.txt'
adding 'pysdl2-0.9.18a1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mpysdl2-0.9.18a1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pysdl2-0.9.18a1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pysdl2-0.9.18a1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/pypslw69bg8n0sk5z1lgvsqw16s02qs7-python3.12-pysdl2-0.9.17-unstable-2025-04-03
checking for references to /build/ in /nix/store/pypslw69bg8n0sk5z1lgvsqw16s02qs7-python3.12-pysdl2-0.9.17-unstable-2025-04-03...
patching script interpreter paths in /nix/store/pypslw69bg8n0sk5z1lgvsqw16s02qs7-python3.12-pysdl2-0.9.17-unstable-2025-04-03
stripping (with command strip and flags -S -p) in  /nix/store/pypslw69bg8n0sk5z1lgvsqw16s02qs7-python3.12-pysdl2-0.9.17-unstable-2025-04-03/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/zlnhpwhcs5s4h9jl7qs4yq93naa7m1yd-python3.12-pysdl2-0.9.17-unstable-2025-04-03-dist
checking for references to /build/ in /nix/store/zlnhpwhcs5s4h9jl7qs4yq93naa7m1yd-python3.12-pysdl2-0.9.17-unstable-2025-04-03-dist...
patching script interpreter paths in /nix/store/zlnhpwhcs5s4h9jl7qs4yq93naa7m1yd-python3.12-pysdl2-0.9.17-unstable-2025-04-03-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sdl2
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_SDL_GetPrefPath\)\ and\ not\ \(test_SDL_AddDelHintCallback\)\ and\ not\ \(test_SDL_HasIntersectionF\)\ and\ not\ \(test_SDL_IntersectFRect\)\ and\ not\ \(test_SDL_UnionFRect\)\ and\ not\ \(test_SDL_EncloseFPoints\)\ and\ not\ \(test_SDL_IntersectFRectAndLine\)\ and\ not\ \(test_SDL_GetSetTextureScaleMode\)\ and\ not\ \(test_init\)\ and\ not\ \(test_logical_size\)\ and\ not\ \(test_copy\)\ and\ not\ \(test_create_sprite\)\ and\ not\ \(test_create_software_sprite\)\ and\ not\ \(test_create_texture_sprite\)\ and\ not\ \(test_from_image\)\ and\ not\ \(test_from_surface\)\ and\ not\ \(test_from_text\)\ and\ not\ \(test_SDL_Init\)\ and\ not\ \(test_SDL_InitSubSystem\)\ and\ not\ \(test_SDL_SetWindowIcon\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.10, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pytest.ini
[1mcollecting ... [0m[1m
collecting 43 items                                                            [0m[1m
collecting 178 items                                                           [0m[1m
collecting 307 items                                                           [0m[1m
collecting 454 items                                                           [0m[1m
collecting 523 items                                                           [0m[1m
collecting 607 items                                                           [0m[1m
collecting 712 items                                                           [0m[1m
collecting 899 items                                                           [0m[1m
collecting 953 items                                                           [0m[1m
collecting 1019 items / 1 skipped                                              [0m[1m
collected 1101 items / 59 deselected / 1 skipped / 1042 selected               [0m

sdl2/test/audio_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m      [  4%][0m
sdl2/test/blendmode_test.py [33ms[0m[32m                                            [  4%][0m
sdl2/test/clipboard_test.py [33ms[0m[32m.[0m[32m                                           [  4%][0m
sdl2/test/cpuinfo_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m                         [  6%][0m
sdl2/test/endian_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                           [  7%][0m
sdl2/test/error_test.py [32m.[0m[32m.[0m[32m                                               [  7%][0m
sdl2/test/events_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m   [ 11%][0m
sdl2/test/filesystem_test.py [32m.[0m[32m                                           [ 11%][0m
sdl2/test/gamecontroller_test.py [33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m [ 15%]
[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m                                                        [ 16%][0m
sdl2/test/guid_test.py [32m.[0m[32m.[0m[32m                                                [ 17%][0m
sdl2/test/hidapi_test.py [32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m                                   [ 18%][0m
sdl2/test/hints_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                          [ 19%][0m
sdl2/test/joystick_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 23%]
[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m                                                                    [ 23%][0m
sdl2/test/keyboard_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                             [ 25%][0m
sdl2/test/locale_test.py [32m.[0m[32m                                               [ 25%][0m
sdl2/test/log_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                       [ 26%][0m
sdl2/test/metal_test.py [33ms[0m[33ms[0m[33ms[0m[32m                                              [ 27%][0m
sdl2/test/mouse_test.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m                                [ 28%][0m
sdl2/test/pixels_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                   [ 31%][0m
sdl2/test/platform_test.py [32m.[0m[32m                                             [ 31%][0m
sdl2/test/power_test.py [32m.[0m[32m                                                [ 31%][0m
sdl2/test/rect_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m              [ 35%][0m
sdl2/test/render_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m [ 39%]
[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m                                                     [ 41%][0m
sdl2/test/rwops_test.py [32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                 [ 44%][0m
sdl2/test/sdl2ext_algorithms_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                [ 45%][0m
sdl2/test/sdl2ext_array_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                             [ 46%][0m
sdl2/test/sdl2ext_color_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m            [ 48%][0m
sdl2/test/sdl2ext_displays_test.py [32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m                               [ 49%][0m
sdl2/test/sdl2ext_draw_test.py [32m.[0m[32m.[0m[32m.[0m[32m                                       [ 49%][0m
sdl2/test/sdl2ext_ebs_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                               [ 51%][0m
sdl2/test/sdl2ext_events_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                  [ 51%][0m
sdl2/test/sdl2ext_font_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                        [ 53%][0m
sdl2/test/sdl2ext_image_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                   [ 53%][0m
sdl2/test/sdl2ext_input_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                   [ 54%][0m
sdl2/test/sdl2ext_mouse_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m                                   [ 55%][0m
sdl2/test/sdl2ext_msgbox_test.py [32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m                                    [ 55%][0m
sdl2/test/sdl2ext_particles_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                               [ 56%][0m
sdl2/test/sdl2ext_pixelaccess_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                               [ 56%][0m
sdl2/test/sdl2ext_renderer_test.py [32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m                          [ 57%][0m
sdl2/test/sdl2ext_resources_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                           [ 58%][0m
sdl2/test/sdl2ext_sprite_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                               [ 59%][0m
sdl2/test/sdl2ext_spritesystem_test.py [33ms[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m                          [ 60%][0m
sdl2/test/sdl2ext_surface_test.py [32m.[0m[32m                                      [ 60%][0m
sdl2/test/sdl2ext_test.py [32m.[0m[32m.[0m[32m.[0m[32m                                            [ 60%][0m
sdl2/test/sdl2ext_uisystem_test.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m                          [ 61%][0m
sdl2/test/sdl2ext_window_test.py [32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                               [ 62%][0m
sdl2/test/sdlgfx_test.py [32m.[0m[32m.[0m[33mX[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m      [ 66%][0m
sdl2/test/sdlimage_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 70%]
[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                             [ 72%][0m
sdl2/test/sdlmixer_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m [ 76%]
[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                           [ 80%][0m
sdl2/test/sdlttf_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 85%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                                  [ 85%][0m
sdl2/test/sensor_test.py [32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                                         [ 86%][0m
sdl2/test/surface_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m            [ 90%][0m
sdl2/test/syswm_test.py [33ms[0m[33m                                                [ 90%][0m
sdl2/test/timer_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33mX[0m[33mX[0m[33m                                          [ 90%][0m
sdl2/test/touch_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                           [ 91%][0m
sdl2/test/version_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                        [ 92%][0m
sdl2/test/video_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[31m [ 96%]
[0m[33ms[0m[33ms[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                                            [ 99%][0m
sdl2/test/vulkan_test.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                                          [100%][0m

=================================== FAILURES ===================================
[31m[1m________________________ test_SDL_SetWindowDisplayMode _________________________[0m

window = <sdl2.video.LP_SDL_Window object at 0x7fff70305450>

    def test_SDL_SetWindowDisplayMode(window):
        # NOTE: Sets the fullscreen mode of the window, so can't easily test
        # NOTE: If set mode not supported, will change to closest supported res
        dindex = sdl2.SDL_GetWindowDisplayIndex(window)
        dmode = sdl2.SDL_DisplayMode()
        ret = sdl2.SDL_GetCurrentDisplayMode(dindex, byref(dmode))
        assert ret == 0
        sdl2.SDL_SetWindowDisplayMode(window, dmode)
        wmode = sdl2.SDL_DisplayMode()
        ret = sdl2.SDL_GetWindowDisplayMode(window, byref(wmode))
        assert ret == 0, _check_error_msg()
>       assert dmode == wmode
[1m[31mE       assert SDL_DisplayMode(1024x768 @ 0Hz) == SDL_DisplayMode(1024x768 @ 60Hz)[0m

[1m[31msdl2/test/video_test.py[0m:393: AssertionError
[31m[1m_________________________ test_SDL_SetWindowFullscreen _________________________[0m

with_sdl = None

    def test_SDL_SetWindowFullscreen(with_sdl):
        # TODO: Add non-hidden test once annoying test toggle implemented
        flags = (
            sdl2.SDL_WINDOW_BORDERLESS | sdl2.SDL_WINDOW_HIDDEN,
            sdl2.SDL_WINDOW_RESIZABLE | sdl2.SDL_WINDOW_HIDDEN,
        )
        is_fullscreen = sdl2.SDL_WINDOW_FULLSCREEN
        for flag in flags:
            window = sdl2.SDL_CreateWindow(b"Test", 0, 0, 1024, 768, flag)
            sdl2.SDL_SetWindowFullscreen(window, True)
            flags = sdl2.SDL_GetWindowFlags(window)
>           assert flags & is_fullscreen == is_fullscreen
[1m[31mE           assert (24 & 1) == 1[0m

[1m[31msdl2/test/video_test.py[0m:651: AssertionError
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m sdl2/test/video_test.py::[1mtest_SDL_SetWindowDisplayMode[0m - assert SDL_DisplayMode(1024x768 @ 0Hz) == SDL_DisplayMode(1024x768 @ 60Hz)
[31mFAILED[0m sdl2/test/video_test.py::[1mtest_SDL_SetWindowFullscreen[0m - assert (24 & 1) == 1
[31m==== [31m[1m2 failed[0m, [32m717 passed[0m, [33m321 skipped[0m, [33m59 deselected[0m, [33m3 xpassed[0m[31m in 50.78s[0m[31m =====[0m
```
### Additional context

Although i experienced this issue with tauon, it is an issue in general with this package.
This was also mentioned in a comment in #402811, but as this is a separate issue i feel like it deserved its own issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/phoenix/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/phoenix/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/phoenix/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/phoenix/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6x6c4r6gpvpbchj5i6q9lbwj5cqk76d4-lix-2.92.0-pre20250118-0795280/share`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@pmiddend

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405057
