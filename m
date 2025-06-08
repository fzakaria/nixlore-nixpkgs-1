From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: 5.3.0 -> 5.4.0
Date: Sun, 08 Jun 2025 14:38:28 +0000
Message-ID: <414660.c2954113418@nixpkgs.nixlore.dev>
In-Reply-To: <414660@nixpkgs.nixlore.dev>
References: <414660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414660#issuecomment-2954113418
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414660`
Commit: `c691e8174ae13ae383cc10797daa1a9b0ed6843c`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- contour
- contour.terminfo

  :white_check_mark: 2 packages built:

- glaze
- termbench-pro

---

Error logs: `x86_64-darwin`

contour
<pre>-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/platforms/libqminimal.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/platforms/libqoffscreen.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_debugger.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_inspector.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_local.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_messages.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_native.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_nativedebugger.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_preview.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_profiler.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_quickprofiler.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_server.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_tcp.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/styles/libqmacstyle.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqcertonlybackend.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqopensslbackend.dylib
-- CPack Qt Plugin: /nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqsecuretransportbackend.dylib
The following argument was not expected: --deep
Run with --help for more information.
rm: cannot remove '/nix/store/dxm4d8cw29sxd1iirmbgdsa931g44p5a-contour-0.6.1.7494/share/contour': No such file or directory</pre>

Not a regression, contour.x86_64-darwin is broken on master https://hydra.nixos.org/build/299169360.
