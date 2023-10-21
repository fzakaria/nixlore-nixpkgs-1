From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix heading levels of Meson hook documentation
Date: Sat, 21 Oct 2023 08:43:27 +0000
Message-ID: <262489.patch.9fbdbba62242@nixpkgs.nixlore.dev>
In-Reply-To: <262489@nixpkgs.nixlore.dev>
References: <262489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262489/commits/9fbdbba622428c3db7dbac2f94b40afc59fe15b2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 10f35ff05df1 ("meson.setupHook: prefer meson commands over ninja")
---
 doc/hooks/meson.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
index 7496def5806f..93e7019c311b 100644
--- a/doc/hooks/meson.section.md
+++ b/doc/hooks/meson.section.md
@@ -12,11 +12,11 @@ By default, `enableParallelBuilding` is enabled as Meson supports parallel build
 
 Controls the flags passed to `meson setup`.
 
-##### `mesonCheckFlags` {#mesoncheckflags}
+### `mesonCheckFlags` {#mesoncheckflags}
 
 Controls the flags passed to `meson test`.
 
-##### `mesonInstallFlags` {#mesoninstallflags}
+### `mesonInstallFlags` {#mesoninstallflags}
 
 Controls the flags passed to `meson install`.
 
@@ -36,10 +36,10 @@ What value to set [`-Dwrap_mode=`](https://mesonbuild.com/Builtin-options.html#c
 
 Disables using Meson’s `configurePhase`.
 
-##### `dontUseMesonCheck` {#dontusemesoncheck}
+### `dontUseMesonCheck` {#dontusemesoncheck}
 
 Disables using Meson’s `checkPhase`.
 
-##### `dontUseMesonInstall` {#dontusemesoninstall}
+### `dontUseMesonInstall` {#dontusemesoninstall}
 
 Disables using Meson’s `installPhase`.
