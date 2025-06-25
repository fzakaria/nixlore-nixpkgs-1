From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Wed, 25 Jun 2025 23:17:55 +0000
Message-ID: <420068.c3006503131@nixpkgs.nixlore.dev>
In-Reply-To: <420068@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#issuecomment-3006503131
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420068`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15889093194

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---

Error logs: `x86_64-darwin`

keymap-drawer
<pre>    from .draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/draw.py", line 13, in <module>
    from keymap_drawer.draw.combo import ComboDrawerMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/combo.py", line 8, in <module>
    from keymap_drawer.draw.utils import UtilsMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/utils.py", line 11, in <module>
    from keymap_drawer.draw.glyph import GlyphMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/glyph.py", line 20, in <module>
    from keymap_drawer.keymap import KeymapData, LayoutKey
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/keymap.py", line 14, in <module>
    from keymap_drawer.physical_layout import PhysicalLayout, PhysicalLayoutGenerator
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/physical_layout.py", line 24, in <module>
    from keymap_drawer.dts import DeviceTree
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/dts.py", line 16, in <module>
    import tree_sitter_devicetree as ts
  File "{{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen({{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <86F01529-39F2-3A2D-B891-15AA5E30EB49> {{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so
  Reason: tried: 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '//parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)</pre>

python312Packages.keymap-drawer
<pre>    from .draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/draw.py", line 13, in <module>
    from keymap_drawer.draw.combo import ComboDrawerMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/combo.py", line 8, in <module>
    from keymap_drawer.draw.utils import UtilsMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/utils.py", line 11, in <module>
    from keymap_drawer.draw.glyph import GlyphMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/glyph.py", line 20, in <module>
    from keymap_drawer.keymap import KeymapData, LayoutKey
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/keymap.py", line 14, in <module>
    from keymap_drawer.physical_layout import PhysicalLayout, PhysicalLayoutGenerator
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/physical_layout.py", line 24, in <module>
    from keymap_drawer.dts import DeviceTree
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/dts.py", line 16, in <module>
    import tree_sitter_devicetree as ts
  File "{{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen({{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/_binding.cpython-312-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <3E87CEE1-19B8-3404-85E2-729F0E5F038A> {{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/_binding.cpython-312-darwin.so
  Reason: tried: 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '//parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---

Error logs: `aarch64-darwin`

keymap-drawer
<pre>    from .draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/draw.py", line 13, in <module>
    from keymap_drawer.draw.combo import ComboDrawerMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/combo.py", line 8, in <module>
    from keymap_drawer.draw.utils import UtilsMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/utils.py", line 11, in <module>
    from keymap_drawer.draw.glyph import GlyphMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/glyph.py", line 20, in <module>
    from keymap_drawer.keymap import KeymapData, LayoutKey
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/keymap.py", line 14, in <module>
    from keymap_drawer.physical_layout import PhysicalLayout, PhysicalLayoutGenerator
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/physical_layout.py", line 24, in <module>
    from keymap_drawer.dts import DeviceTree
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/dts.py", line 16, in <module>
    import tree_sitter_devicetree as ts
  File "{{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen({{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <F0D5A9F8-FECD-3275-A29C-121AABBC74EC> {{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so
  Reason: tried: 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '//parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)</pre>

python312Packages.keymap-drawer
<pre>    from .draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/draw.py", line 13, in <module>
    from keymap_drawer.draw.combo import ComboDrawerMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/combo.py", line 8, in <module>
    from keymap_drawer.draw.utils import UtilsMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/utils.py", line 11, in <module>
    from keymap_drawer.draw.glyph import GlyphMixin
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/draw/glyph.py", line 20, in <module>
    from keymap_drawer.keymap import KeymapData, LayoutKey
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/keymap.py", line 14, in <module>
    from keymap_drawer.physical_layout import PhysicalLayout, PhysicalLayoutGenerator
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/physical_layout.py", line 24, in <module>
    from keymap_drawer.dts import DeviceTree
  File "{{storeDir}}/lib/python3.12/site-packages/keymap_drawer/dts.py", line 16, in <module>
    import tree_sitter_devicetree as ts
  File "{{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen({{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/_binding.cpython-312-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <77A7F354-0BC8-3771-B38D-5B3537DA8C48> {{storeDir}}/lib/python3.12/site-packages/tree_sitter_devicetree/_binding.cpython-312-darwin.so
  Reason: tried: 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '//parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)</pre>
