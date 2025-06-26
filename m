From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Thu, 26 Jun 2025 04:49:09 +0000
Message-ID: <419870.c3007039928@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3007039928
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419870`
Commit: `cc5d6149b3a010627f7be18805bd7bbbba6f2895`

---
### `x86_64-linux`

  :x: 33 packages failed to build:

- archivy
- archivy.dist
- changedetection-io
- changedetection-io.dist
- gnome-feeds
- mealie
- mealie.dist
- newelle
- offpunk
- offpunk.dist
- open-web-calendar
- open-web-calendar.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- qutebrowser
- qutebrowser-qt5
- qutebrowser-qt5.dist
- qutebrowser.dist
- tandoor-recipes

  :white_check_mark: 6 packages built:

- mediagoblin
- mediagoblin.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist

---

Error logs: `x86_64-linux`

open-web-calendar
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/xm7nzawgs95p1i6nqgn0v0f85xwsks82-open-web-calendar-1.49
      ...depending on: /nix/store/zm233mz21avh72kd77fj8bks1371zry2-python3.13-caldav-1.6.0
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/xm7nzawgs95p1i6nqgn0v0f85xwsks82-open-web-calendar-1.49
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.html-sanitizer
<pre>patching script interpreter paths in /nix/store/ry9nxvvsvwszxdsfj5jm8n4nsqp5436v-python3.13-html-sanitizer-2.4.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/dprcksd7z8hh1phl1a79z64kx96lj5m2-python3.13-html-sanitizer-2.4.4
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/dprcksd7z8hh1phl1a79z64kx96lj5m2-python3.13-html-sanitizer-2.4.4
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.html-text
<pre>patching script interpreter paths in /nix/store/f1f1fbg0h0nv96hkmjm8j5xam0nl1c7b-python3.13-html-text-0.6.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/vsqxq28x5miiib67b60wwjb2qglhqz4q-python3.13-html-text-0.6.2
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/vsqxq28x5miiib67b60wwjb2qglhqz4q-python3.13-html-text-0.6.2
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.justext
<pre>patching script interpreter paths in /nix/store/iqnqh59n8nvykb906a7r87js5xybssz9-python3.13-justext-3.0.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/srbgb1w9irnwjaj25yncch8f8bjjbmam-python3.13-justext-3.0.2
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/srbgb1w9irnwjaj25yncch8f8bjjbmam-python3.13-justext-3.0.2
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.newspaper3k
<pre>patching script interpreter paths in /nix/store/c8fav1nnn1c0xl707fbsmllsbv4hmrq9-python3.13-newspaper3k-0.2.8-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/wzjphxkia1b730x23dlgxdxvnddbz0mc-python3.13-newspaper3k-0.2.8
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/wzjphxkia1b730x23dlgxdxvnddbz0mc-python3.13-newspaper3k-0.2.8
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.readability-lxml
<pre>patching script interpreter paths in /nix/store/iny3nz4lzmwih7x1gw9df9bfwqh0q587-python3.13-readability-lxml-0.8.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'lxml':
  lxml 5.4.0 (/nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/jwgj9zr3s5bypqg4xqiba1gix1wy87r4-python3.13-readability-lxml-0.8.1
      ...depending on: /nix/store/bm2dljm2ib04zhw4dlsc1kd1gkq67cw3-python3.13-lxml-5.4.0
  lxml 5.4.0 (/nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0)
    dependency chain:
      this derivation: /nix/store/jwgj9zr3s5bypqg4xqiba1gix1wy87r4-python3.13-readability-lxml-0.8.1
      ...depending on: /nix/store/c22ypbdahwx5i67wb9h7aqd5ds7qnd4a-python3.13-lxml-html-clean-0.4.2
      ...depending on: /nix/store/5wvvvjfykx1ayhpmdra0hsvq60ym0rb5-python3.13-lxml-5.4.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>
