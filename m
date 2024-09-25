From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-launcher: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Wed, 25 Sep 2024 19:55:08 +0000
Message-ID: <344514.patch.0606d32e6304@nixpkgs.nixlore.dev>
In-Reply-To: <344514@nixpkgs.nixlore.dev>
References: <344514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344514/commits/0606d32e6304c3c922a50b0235f54338bf46d76d
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-launcher/Cargo.lock  | 41 +++++++++------------
 pkgs/by-name/co/cosmic-launcher/package.nix |  6 +--
 2 files changed, 20 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-launcher/Cargo.lock b/pkgs/by-name/co/cosmic-launcher/Cargo.lock
index 6dd15a7ff5ac..e3f89634060a 100644
--- a/pkgs/by-name/co/cosmic-launcher/Cargo.lock
+++ b/pkgs/by-name/co/cosmic-launcher/Cargo.lock
@@ -1105,7 +1105,7 @@ dependencies = [
 [[package]]
 name = "cosmic-config"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "atomicwrites",
  "cosmic-config-derive",
@@ -1127,7 +1127,7 @@ dependencies = [
 [[package]]
 name = "cosmic-config-derive"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "quote",
  "syn 1.0.109",
@@ -1188,7 +1188,7 @@ dependencies = [
 [[package]]
 name = "cosmic-text"
 version = "0.12.1"
-source = "git+https://github.com/pop-os/cosmic-text.git#58c2ccd1fb3daf0abc792f9dd52b5766b7125ccd"
+source = "git+https://github.com/pop-os/cosmic-text.git#e16b39f29c84773a05457fe39577a602de27855c"
 dependencies = [
  "bitflags 2.6.0",
  "fontdb",
@@ -1210,7 +1210,7 @@ dependencies = [
 [[package]]
 name = "cosmic-theme"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "almost",
  "cosmic-config",
@@ -2607,7 +2607,7 @@ dependencies = [
 [[package]]
 name = "iced"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "dnd",
  "iced_accessibility",
@@ -2625,7 +2625,7 @@ dependencies = [
 [[package]]
 name = "iced_accessibility"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "accesskit",
  "accesskit_unix",
@@ -2634,7 +2634,7 @@ dependencies = [
 [[package]]
 name = "iced_core"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "bitflags 2.6.0",
  "dnd",
@@ -2656,7 +2656,7 @@ dependencies = [
 [[package]]
 name = "iced_futures"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "futures",
  "iced_core",
@@ -2669,7 +2669,7 @@ dependencies = [
 [[package]]
 name = "iced_graphics"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "bitflags 2.6.0",
  "bytemuck",
@@ -2693,7 +2693,7 @@ dependencies = [
 [[package]]
 name = "iced_renderer"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "iced_graphics",
  "iced_tiny_skia",
@@ -2705,7 +2705,7 @@ dependencies = [
 [[package]]
 name = "iced_runtime"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "dnd",
  "iced_accessibility",
@@ -2719,7 +2719,7 @@ dependencies = [
 [[package]]
 name = "iced_sctk"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "enum-repr",
  "float-cmp",
@@ -2745,7 +2745,7 @@ dependencies = [
 [[package]]
 name = "iced_style"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "iced_core",
  "once_cell",
@@ -2755,7 +2755,7 @@ dependencies = [
 [[package]]
 name = "iced_tiny_skia"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "bytemuck",
  "cosmic-text",
@@ -2772,7 +2772,7 @@ dependencies = [
 [[package]]
 name = "iced_wgpu"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "as-raw-xcb-connection",
  "bitflags 2.6.0",
@@ -2801,7 +2801,7 @@ dependencies = [
 [[package]]
 name = "iced_widget"
 version = "0.12.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "dnd",
  "iced_renderer",
@@ -3094,7 +3094,7 @@ checksum = "97b3888a4aecf77e811145cadf6eef5901f4782c53886191b2f693f24761847c"
 [[package]]
 name = "libcosmic"
 version = "0.1.0"
-source = "git+https://github.com/pop-os/libcosmic/#22138671b4af21b58a4273a5aa2f7b4c3247c393"
+source = "git+https://github.com/pop-os/libcosmic/#57256e53e58146e5984783ea6c29d0af515bebea"
 dependencies = [
  "apply",
  "ashpd 0.9.1",
@@ -3129,7 +3129,6 @@ dependencies = [
  "shlex",
  "slotmap",
  "taffy",
- "textdistance",
  "thiserror",
  "tokio",
  "tracing",
@@ -4996,12 +4995,6 @@ dependencies = [
  "winapi-util",
 ]
 
-[[package]]
-name = "textdistance"
-version = "1.0.2"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d321c8576c2b47e43953e9cce236550d4cd6af0a6ce518fe084340082ca6037b"
-
 [[package]]
 name = "thiserror"
 version = "1.0.63"
diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index 5ff34d7528e1..5162ba3623b6 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cosmic-launcher";
-  version = "1.0.0-alpha.1";
+  version = "1.0.0-alpha.2";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
     rev = "epoch-${version}";
-    hash = "sha256-LzTVtXyNgaVKyARmrmb6YUi4dWa20EwM1SYMlnawtzk=";
+    hash = "sha256-XF9xC7oq6WTIawmA8OTkz/wjTycwXtpcbdMogRSlMZ8=";
   };
 
   cargoLock = {
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
       "atomicwrites-0.4.2" = "sha256-QZSuGPrJXh+svMeFWqAXoqZQxLq/WfIiamqvjJNVhxA=";
       "clipboard_macos-0.1.0" = "sha256-cG5vnkiyDlQnbEfV2sPbmBYKv1hd3pjJrymfZb8ziKk=";
       "cosmic-client-toolkit-0.1.0" = "sha256-1XtyEvednEMN4MApxTQid4eed19dEN5ZBDt/XRjuda0=";
-      "cosmic-config-0.1.0" = "sha256-jJ4pBE3WrWpTc0PIFvRLAoenMR43oSNG9jyYXDLZGaE=";
+      "cosmic-config-0.1.0" = "sha256-FRSM3YQuP5eJhUlD5uS6l5A/d422W7ZtT4GcVOubxWw=";
       "cosmic-settings-daemon-0.1.0" = "sha256-+1XB7r45Uc71fLnNR4U0DUF2EB8uzKeE4HIrdvKhFXo=";
       "cosmic-text-0.12.1" = "sha256-x0XTxzbmtE2d4XCG/Nuq3DzBpz15BbnjRRlirfNJEiU=";
       "d3d12-0.19.0" = "sha256-usrxQXWLGJDjmIdw1LBXtBvX+CchZDvE8fHC0LjvhD4=";
