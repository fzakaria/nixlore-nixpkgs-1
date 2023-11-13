From: "Lucas Hazel" <lucas@hazel.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update tophat_at_fflewddur.github.io.patch
Date: Mon, 13 Nov 2023 07:37:34 +0000
Message-ID: <267160.patch.2a39da734045@nixpkgs.nixlore.dev>
In-Reply-To: <267160@nixpkgs.nixlore.dev>
References: <267160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267160/commits/2a39da7340457377950deb7aff24ab49ae11d646
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tophat_at_fflewddur.github.io.patch            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
index a74645d6de38..9556fc982a69 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
@@ -1,4 +1,4 @@
-diff --git a/tophat@fflewddur.github.io/extension.js b/tophat@fflewddur.github.io/extension.js
+diff --git a/extension.js b/extension.js
 index 400a4cd..25b4456 100644
 --- a/tophat@fflewddur.github.io/extension.js
 +++ b/tophat@fflewddur.github.io/extension.js
@@ -11,10 +11,10 @@ index 400a4cd..25b4456 100644
  let depFailures = [];
  let missingLibs = [];
  
-diff --git a/tophat@fflewddur.github.io/lib/shared.js b/tophat@fflewddur.github.io/lib/shared.js
+diff --git a/lib/shared.js b/lib/shared.js
 index 0f19efa..a3f6e02 100644
---- a/tophat@fflewddur.github.io/lib/shared.js
-+++ b/tophat@fflewddur.github.io/lib/shared.js
+--- a/lib/shared.js
++++ b/lib/shared.js
 @@ -21,6 +21,8 @@
  /* exported getProcessList, getProcessName, bytesToHumanString, getPartitions */
  /* exported roundMax */
@@ -24,10 +24,10 @@ index 0f19efa..a3f6e02 100644
  const {Gio, GTop} = imports.gi;
  const ExtensionUtils = imports.misc.extensionUtils;
  const Me = ExtensionUtils.getCurrentExtension();
-diff --git a/tophat@fflewddur.github.io/prefs.js b/tophat@fflewddur.github.io/prefs.js
+diff --git a/prefs.js b/prefs.js
 index 4775e18..856545e 100644
---- a/tophat@fflewddur.github.io/prefs.js
-+++ b/tophat@fflewddur.github.io/prefs.js
+--- a/prefs.js
++++ b/prefs.js
 @@ -19,6 +19,8 @@
  
  /* exported init, fillPreferencesWindow, buildPrefsWidget */
