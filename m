From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 09:36:08 +0000
Message-ID: <418779.c3004102974@nixpkgs.nixlore.dev>
In-Reply-To: <418779@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#issuecomment-3004102974
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418779`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/15872495218

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 40 packages built:

- git-sim
- git-sim.dist
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- printrun
- printrun.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.manim.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- wlr-layout-ui
- wlr-layout-ui.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 40 packages built:

- git-sim
- git-sim.dist
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- printrun
- printrun.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.manim.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- wlr-layout-ui
- wlr-layout-ui.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python312Packages.pyrender
- python312Packages.pyrender.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist

  :white_check_mark: 12 packages built:

- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyrender
<pre>    from OpenGL import platform, _configflags
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/__init__.py", line 59, in <module>
    _load()
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/__init__.py", line 55, in _load
    plugin.install(globals())
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 108, in install
    namespace[name] = getattr(self, name, None)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
            ^^^^^^^^^^^^^^
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/egl.py", line 106, in GetCurrentContext
    return self.EGL.eglGetCurrentContext
           ^^^^^^^^
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
            ^^^^^^^^^^^^^^
  File "/nix/store/xdkzsjqm1pylcwyhs3rlpss50plx44ad-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/egl.py", line 86, in EGL
    raise ImportError("Unable to load EGL library", *err.args)
ImportError: ('Unable to load EGL library', "dlopen(EGL, 0x000A): tried: 'EGL' (no such file), '/System/Volumes/Preboot/Cryptexes/OSEGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache), 'EGL' (no such file), '/usr/local/lib/EGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache)", 'EGL', None)</pre>

python313Packages.pyrender
<pre>    from OpenGL import platform, _configflags
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/__init__.py", line 59, in <module>
    _load()
    ~~~~~^^
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/__init__.py", line 55, in _load
    plugin.install(globals())
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 108, in install
    namespace[name] = getattr(self, name, None)
                      ~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/egl.py", line 106, in GetCurrentContext
    return self.EGL.eglGetCurrentContext
           ^^^^^^^^
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
  File "/nix/store/3ral9j8msmvxaqfz9rvli00fb93iqgkl-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/egl.py", line 86, in EGL
    raise ImportError("Unable to load EGL library", *err.args)
ImportError: ('Unable to load EGL library', "dlopen(EGL, 0x000A): tried: 'EGL' (no such file), '/System/Volumes/Preboot/Cryptexes/OSEGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache), 'EGL' (no such file), '/usr/local/lib/EGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache)", 'EGL', None)</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python312Packages.pyrender
- python312Packages.pyrender.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist

  :white_check_mark: 12 packages built:

- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyrender
<pre>    from OpenGL import platform, _configflags
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/__init__.py", line 59, in <module>
    _load()
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/__init__.py", line 55, in _load
    plugin.install(globals())
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 108, in install
    namespace[name] = getattr(self, name, None)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
            ^^^^^^^^^^^^^^
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/egl.py", line 106, in GetCurrentContext
    return self.EGL.eglGetCurrentContext
           ^^^^^^^^
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
            ^^^^^^^^^^^^^^
  File "/nix/store/c5zs8amjfl79nzab68m2lki0ahwkj39z-python3.12-pyopengl-3.1.9/lib/python3.12/site-packages/OpenGL/platform/egl.py", line 86, in EGL
    raise ImportError("Unable to load EGL library", *err.args)
ImportError: ('Unable to load EGL library', "dlopen(EGL, 0x000A): tried: 'EGL' (no such file), '/System/Volumes/Preboot/Cryptexes/OSEGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache), 'EGL' (no such file), '/usr/local/lib/EGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache)", 'EGL', None)</pre>

python313Packages.pyrender
<pre>    from OpenGL import platform, _configflags
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/__init__.py", line 59, in <module>
    _load()
    ~~~~~^^
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/__init__.py", line 55, in _load
    plugin.install(globals())
    ~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 108, in install
    namespace[name] = getattr(self, name, None)
                      ~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/egl.py", line 106, in GetCurrentContext
    return self.EGL.eglGetCurrentContext
           ^^^^^^^^
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/baseplatform.py", line 19, in __get__
    value = self.fget(obj)
  File "/nix/store/wi8a22fmsj273bgx49w2ascm79kkcyvz-python3.13-pyopengl-3.1.9/lib/python3.13/site-packages/OpenGL/platform/egl.py", line 86, in EGL
    raise ImportError("Unable to load EGL library", *err.args)
ImportError: ('Unable to load EGL library', "dlopen(EGL, 0x000A): tried: 'EGL' (no such file), '/System/Volumes/Preboot/Cryptexes/OSEGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache), 'EGL' (no such file), '/usr/local/lib/EGL' (no such file), '/usr/lib/EGL' (no such file, not in dyld cache)", 'EGL', None)</pre>
