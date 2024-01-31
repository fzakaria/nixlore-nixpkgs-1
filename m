From: "William Boulanger" <willbou2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] element-desktop-nightly: added myself as the maintainer
Date: Wed, 31 Jan 2024 04:23:06 +0000
Message-ID: <285179.patch.8e8790df52b7@nixpkgs.nixlore.dev>
In-Reply-To: <285179@nixpkgs.nixlore.dev>
References: <285179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285179/commits/8e8790df52b7c3b5dda3a0e6278c9d1fe5eab23e
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 .../instant-messengers/element-desktop-nightly/default.nix  | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 281dd59e3dd3..b4f6ca95b744 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -60,6 +60,12 @@
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
+  willbou1 = {
+    name = "William Boulanger";
+    github = "willbou1";
+    email = "willbou2@gmail.com";
+    githubId = 6372967;
+  };
   _0b11stan = {
     name = "Tristan Auvinet Pinaudeau";
     email = "tristan@tic.sh";
diff --git a/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix b/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
index 9502183ed159..7691e29c16ec 100644
--- a/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
+++ b/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
@@ -116,7 +116,7 @@ in stdenv.mkDerivation {
         description = "A feature-rich client for Matrix.org (nightly unstable build)";
         homepage = "https://element.io";
         license = licenses.asl20;
-        maintainers = teams.matrix.members;
+        maintainers = maintainers.willbou1;
         mainProgram = "element-desktop-nightly";
     };
 }
