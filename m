From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] yuzu, citra: add notice
Date: Wed, 13 Mar 2024 11:22:39 +0000
Message-ID: <295587.patch.eb56a703b02f@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587/commits/eb56a703b02fa98aeedd046509d81359aae2e31a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/citra/default.nix | 6 ++++++
 pkgs/applications/emulators/yuzu/mainline.nix | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/applications/emulators/citra/default.nix b/pkgs/applications/emulators/citra/default.nix
index 6995e6b65edb..b1bacedb5729 100644
--- a/pkgs/applications/emulators/citra/default.nix
+++ b/pkgs/applications/emulators/citra/default.nix
@@ -1,3 +1,9 @@
+# NOTICE: The company behind Citra was SLAPPed to death and was forced to nuke
+# the upstream repos. This package is therefore without an active upstream and
+# may break at any time. If you maintain a dependency of this package and yuzu
+# broke because of a change in your package, please notify us maintainers and
+# pay no further attention.
+
 { branch
 , qt6Packages
 , fetchFromGitHub
diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
index 67251d2fa73e..97780a66c909 100644
--- a/pkgs/applications/emulators/yuzu/mainline.nix
+++ b/pkgs/applications/emulators/yuzu/mainline.nix
@@ -1,3 +1,9 @@
+# NOTICE: The company behind Yuzu was SLAPPed to death and was forced to nuke
+# the upstream repos. This package is therefore without an active upstream and
+# may break at any time. If you maintain a dependency of this package and yuzu
+# broke because of a change in your package, please notify us maintainers and
+# pay no further attention.
+
 { lib
 , stdenv
 , fetchFromGitHub
