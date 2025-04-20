From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixpkgs-manual: format documentation with Prettier
Date: Sun, 20 Apr 2025 18:26:20 +0000
Message-ID: <400369.patch.1a1119552bea@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369/commits/1a1119552bea9c772c00fef65c42744618381e3e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

command: `cd doc; prettier --write .`
---
 doc/README.md                                 |   43 +-
 doc/anchor-use.js                             |    6 +-
 doc/build-helpers.md                          |    2 +-
 doc/build-helpers/dev-shell-tools.chapter.md  |    5 +
 doc/build-helpers/fetchers.chapter.md         |   51 +-
 .../fixed-point-arguments.chapter.md          |    1 +
 .../images/appimagetools.section.md           |    6 +-
 .../images/dockertools.section.md             |   48 +
 .../images/makediskimage.section.md           |    2 +
 doc/build-helpers/images/ocitools.section.md  |    2 +
 .../images/portableservice.section.md         |    4 +
 .../special/checkpoint-build.section.md       |   16 +-
 doc/build-helpers/special/fakenss.section.md  |    4 +
 .../special/makesetuphook.section.md          |   12 +-
 doc/build-helpers/special/mkshell.section.md  |    8 +-
 doc/build-helpers/special/vm-tools.section.md |   79 +-
 doc/build-helpers/testers.chapter.md          |   33 +-
 .../trivial-build-helpers.chapter.md          |   74 +-
 .../submitting-changes.chapter.md             |    1 -
 doc/development/opening-issues.chapter.md     |    6 +-
 doc/functions/generators.section.md           |    1 +
 doc/hooks/memcached-test-hook.section.md      |    5 +-
 doc/hooks/mpi-check-hook.section.md           |    6 +-
 doc/hooks/patch-rc-path-hooks.section.md      |    9 +-
 doc/hooks/postgresql-test-hook.section.md     |   24 +-
 doc/hooks/redis-test-hook.section.md          |    4 +-
 doc/hooks/waf.section.md                      |    2 +-
 doc/hooks/zig.section.md                      |    2 +-
 doc/interoperability/cyclonedx.md             |   55 +-
 doc/languages-frameworks/agda.section.md      |   20 +-
 doc/languages-frameworks/android.section.md   |   50 +-
 doc/languages-frameworks/beam.section.md      |    4 +
 doc/languages-frameworks/bower.section.md     |   12 +-
 doc/languages-frameworks/coq.section.md       |   82 +-
 doc/languages-frameworks/cosmic.section.md    |    2 +-
 doc/languages-frameworks/crystal.section.md   |    1 +
 doc/languages-frameworks/cuda.section.md      |   31 +-
 doc/languages-frameworks/cuelang.section.md   |    5 +-
 doc/languages-frameworks/dhall.section.md     |   78 +-
 doc/languages-frameworks/dlang.section.md     |   21 +-
 doc/languages-frameworks/dotnet.section.md    |   92 +-
 .../emscripten.section.md                     |   13 +-
 doc/languages-frameworks/factor.section.md    |   11 +-
 doc/languages-frameworks/gnome.section.md     |   18 +-
 doc/languages-frameworks/go.section.md        |    6 +-
 doc/languages-frameworks/gradle.section.md    |    7 +-
 doc/languages-frameworks/hare.section.md      |    6 +-
 doc/languages-frameworks/haskell.section.md   |  101 +-
 doc/languages-frameworks/hy.section.md        |    1 +
 doc/languages-frameworks/idris2.section.md    |    2 +
 doc/languages-frameworks/index.md             |    2 +
 doc/languages-frameworks/ios.section.md       |   32 +-
 .../javascript.section.md                     |   52 +-
 doc/languages-frameworks/julia.section.md     |   14 +-
 doc/languages-frameworks/lua.section.md       |   26 +-
 doc/languages-frameworks/maven.section.md     |   22 +-
 doc/languages-frameworks/neovim.section.md    |   18 +-
 doc/languages-frameworks/nim.section.md       |   20 +-
 doc/languages-frameworks/ocaml.section.md     |    1 +
 doc/languages-frameworks/octave.section.md    |    3 +-
 .../pkg-config.section.md                     |    6 +-
 doc/languages-frameworks/python.section.md    |  158 +-
 doc/languages-frameworks/r.section.md         |    5 +-
 doc/languages-frameworks/ruby.section.md      |    4 +
 doc/languages-frameworks/rust.section.md      |  138 +-
 doc/languages-frameworks/scheme.section.md    |    1 -
 doc/languages-frameworks/texlive.section.md   |    9 +
 doc/languages-frameworks/vim.section.md       |    6 +-
 doc/module-system/module-system.chapter.md    |    9 +-
 doc/packages/build-support.md                 |    5 +-
 doc/packages/darwin-builder.section.md        |    2 +-
 doc/packages/emacs.section.md                 |    1 +
 doc/packages/etc-files.section.md             |    3 +-
 doc/packages/firefox.section.md               |    1 +
 doc/packages/fish.section.md                  |    3 -
 doc/packages/inkscape.section.md              |    1 +
 doc/packages/python-tree-sitter.section.md    |    1 -
 doc/packages/vcpkg.section.md                 |   12 +-
 doc/preface.chapter.md                        |    1 +
 doc/redirects.json                            | 3862 +++++------------
 doc/release-notes/rl-2505.section.md          |   13 +-
 doc/release-notes/rl-2511.section.md          |    4 +-
 doc/stdenv/cross-compilation.chapter.md       |   52 +-
 doc/stdenv/meta.chapter.md                    |    9 +-
 doc/stdenv/passthru.chapter.md                |    8 +
 doc/stdenv/platform-notes.chapter.md          |   20 +-
 doc/stdenv/stdenv.chapter.md                  |   49 +-
 doc/style.css                                 |  414 +-
 doc/using/configuration.chapter.md            |  190 +-
 doc/using/overlays.chapter.md                 |   44 +-
 doc/using/overrides.chapter.md                |    2 +-
 91 files changed, 2309 insertions(+), 3988 deletions(-)

[nixlore: this patch is 534571 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/README.md b/doc/README.md
diff --git a/doc/anchor-use.js b/doc/anchor-use.js
diff --git a/doc/build-helpers.md b/doc/build-helpers.md
diff --git a/doc/build-helpers/dev-shell-tools.chapter.md b/doc/build-helpers/dev-shell-tools.chapter.md
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
diff --git a/doc/build-helpers/images/portableservice.section.md b/doc/build-helpers/images/portableservice.section.md
diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
diff --git a/doc/build-helpers/special/fakenss.section.md b/doc/build-helpers/special/fakenss.section.md
diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
diff --git a/doc/build-helpers/special/mkshell.section.md b/doc/build-helpers/special/mkshell.section.md
diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
diff --git a/doc/development/opening-issues.chapter.md b/doc/development/opening-issues.chapter.md
diff --git a/doc/functions/generators.section.md b/doc/functions/generators.section.md
diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
diff --git a/doc/hooks/mpi-check-hook.section.md b/doc/hooks/mpi-check-hook.section.md
diff --git a/doc/hooks/patch-rc-path-hooks.section.md b/doc/hooks/patch-rc-path-hooks.section.md
diff --git a/doc/hooks/postgresql-test-hook.section.md b/doc/hooks/postgresql-test-hook.section.md
diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md
diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
diff --git a/doc/languages-frameworks/cosmic.section.md b/doc/languages-frameworks/cosmic.section.md
diff --git a/doc/languages-frameworks/crystal.section.md b/doc/languages-frameworks/crystal.section.md
diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
diff --git a/doc/languages-frameworks/cuelang.section.md b/doc/languages-frameworks/cuelang.section.md
diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
diff --git a/doc/languages-frameworks/hare.section.md b/doc/languages-frameworks/hare.section.md
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
diff --git a/doc/languages-frameworks/hy.section.md b/doc/languages-frameworks/hy.section.md
diff --git a/doc/languages-frameworks/idris2.section.md b/doc/languages-frameworks/idris2.section.md
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
diff --git a/doc/languages-frameworks/ios.section.md b/doc/languages-frameworks/ios.section.md
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
diff --git a/doc/languages-frameworks/scheme.section.md b/doc/languages-frameworks/scheme.section.md
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
diff --git a/doc/packages/etc-files.section.md b/doc/packages/etc-files.section.md
diff --git a/doc/packages/firefox.section.md b/doc/packages/firefox.section.md
diff --git a/doc/packages/fish.section.md b/doc/packages/fish.section.md
diff --git a/doc/packages/inkscape.section.md b/doc/packages/inkscape.section.md
diff --git a/doc/packages/python-tree-sitter.section.md b/doc/packages/python-tree-sitter.section.md
diff --git a/doc/packages/vcpkg.section.md b/doc/packages/vcpkg.section.md
diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
diff --git a/doc/redirects.json b/doc/redirects.json
diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
diff --git a/doc/style.css b/doc/style.css
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md

The whole patch: https://github.com/NixOS/nixpkgs/commit/1a1119552bea9c772c00fef65c42744618381e3e.patch
