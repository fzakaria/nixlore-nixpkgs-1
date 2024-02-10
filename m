From: "Meliketoaste" <emilnord77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] changed file name
Date: Sat, 10 Feb 2024 18:41:38 +0000
Message-ID: <287838.patch.78cfd47b1187@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/78cfd47b11875c1190ab43137ae9b2e4330dce65
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/default.nix | 23 -----------------------
 pkgs/by-name/se/sesh/package.nix | 23 +++++++++++++++++++++++
 2 files changed, 23 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/se/sesh/default.nix
 create mode 100644 pkgs/by-name/se/sesh/package.nix

diff --git a/pkgs/by-name/se/sesh/default.nix b/pkgs/by-name/se/sesh/default.nix
deleted file mode 100644
index bc3b22a81017..000000000000
--- a/pkgs/by-name/se/sesh/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "sesh";
-  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
-
-  src = fetchFromGitHub {
-    owner = "joshmedeski";
-    repo = "sesh";
-    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
-    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
-  };
-
-  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
-
-  meta = with lib; {
-    description = "Smart session manager for the terminal.";
-    homepage = "https://github.com/joshmedeski/sesh";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Meliketoaste ];
-  };
-
-}
diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
new file mode 100644
index 000000000000..bc3b22a81017
--- /dev/null
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "sesh";
+  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
+
+  src = fetchFromGitHub {
+    owner = "joshmedeski";
+    repo = "sesh";
+    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
+    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
+  };
+
+  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
+
+  meta = with lib; {
+    description = "Smart session manager for the terminal.";
+    homepage = "https://github.com/joshmedeski/sesh";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Meliketoaste ];
+  };
+
+}
