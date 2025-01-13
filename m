From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] astal.io: revise description
Date: Mon, 13 Jan 2025 21:38:20 +0000
Message-ID: <373562.patch.5761b6fa1c51@nixpkgs.nixlore.dev>
In-Reply-To: <373562@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562/commits/5761b6fa1c513ca2249c92d28802053e7c4a129a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/modules/io.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/astal/modules/io.nix b/pkgs/development/libraries/astal/modules/io.nix
index 716430bdf5a1..be3bdf2e164a 100644
--- a/pkgs/development/libraries/astal/modules/io.nix
+++ b/pkgs/development/libraries/astal/modules/io.nix
@@ -2,7 +2,13 @@
 (buildAstalModule {
   name = "io";
   sourceRoot = "lib/astal/io";
-  meta.description = "Astal core library";
+  meta = {
+    description = "Astal core library";
+    longDescription = ''
+      Astal is a collection of building blocks for creating custom desktop shells
+    '';
+    mainProgram = "astal";
+  };
 }).overrideAttrs
   {
     # add an update script only in one place,
