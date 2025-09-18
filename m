From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pidgin3: init at 2.92.1
Date: Thu, 18 Sep 2025 16:06:58 +0000
Message-ID: <350411.c3308326937@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411#issuecomment-3308326937
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 350411`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/17834430168

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 17 packages built:

- birb
- birb.dev
- birb.doc
- gplugin
- gplugin.dev
- gplugin.doc
- hasl
- hasl.dev
- hasl.doc
- ibis
- ibis.dev
- ibis.doc
- pidgin3
- seagull
- xeme
- xeme.dev
- xeme.doc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 17 packages built:

- birb
- birb.dev
- birb.doc
- gplugin
- gplugin.dev
- gplugin.doc
- hasl
- hasl.dev
- hasl.doc
- ibis
- ibis.dev
- ibis.doc
- pidgin3
- seagull
- xeme
- xeme.dev
- xeme.doc

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gplugin
- gplugin.dev
- gplugin.doc
- pidgin3

  :white_check_mark: 13 packages built:

- birb
- birb.dev
- birb.doc
- hasl
- hasl.dev
- hasl.doc
- ibis
- ibis.dev
- ibis.doc
- seagull
- xeme
- xeme.dev
- xeme.doc

---

Error logs: `x86_64-darwin`

gplugin
<pre>22/23 doc-check                      OK              7.17s
[23/23] 🌓 doc-check                                 6s
[23/23] 🌔 doc-check                                 7s
[23/23] 🌕 doc-check                                 8s
[23/23] 🌖 doc-check                                 9s
[23/23] 🌗 doc-check                                10s
[23/23] 🌘 doc-check                                11s
23/23 doc-check                      OK             11.37s

Summary of Failures:

 1/23 auto-load              FAIL            0.26s   killed by signal 6 SIGABRT
 6/23 core                   FAIL            0.52s   killed by signal 5 SIGTRAP
11/23 plugin-manager-paths   FAIL            0.11s   killed by signal 5 SIGTRAP
12/23 option-group           FAIL            0.14s   killed by signal 5 SIGTRAP

Ok:                19
Fail:              4

Full log written to /nix/var/nix/builds/nix-build-gplugin-0.44.2.drv-11067-3636511525/hg-archive/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pidgin3

  :white_check_mark: 16 packages built:

- birb
- birb.dev
- birb.doc
- gplugin
- gplugin.dev
- gplugin.doc
- hasl
- hasl.dev
- hasl.doc
- ibis
- ibis.dev
- ibis.doc
- seagull
- xeme
- xeme.dev
- xeme.doc

---

Error logs: `aarch64-darwin`

pidgin3
<pre>Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
Run-time dependency gtk4 found: YES 4.18.6
Run-time dependency libadwaita-1 found: YES 1.7.6
Run-time dependency libspelling-1 found: YES 0.4.9
Run-time dependency birb found: YES 0.5.0
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.12
Run-time dependency gstreamer-1.0 found: YES 1.26.5
Run-time dependency gstreamer-app-1.0 found: YES 1.26.5
Run-time dependency json-glib-1.0 found: YES 1.10.6
Run-time dependency libsoup-3.0 found: YES 3.6.5
Run-time dependency libxml-2.0 found: YES 2.14.5
Run-time dependency pango found: YES 1.56.3
Run-time dependency seagull found: YES 0.5.0
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency sqlite3 found: NO (tried pkgconfig and framework)

meson.build:248:10: ERROR: Dependency &quot;sqlite3&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/var/nix/builds/nix-build-pidgin3-2.92.1.drv-3225-1765484707/hg-archive/build/meson-logs/meson-log.txt</pre>
