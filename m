From: "Andriy Mykhaylyk" <erp.lsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bump version and hashes
Date: Sun, 02 Mar 2025 17:45:28 +0000
Message-ID: <386436.patch.8e9e24cc093d@nixpkgs.nixlore.dev>
In-Reply-To: <386436@nixpkgs.nixlore.dev>
References: <386436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386436/commits/8e9e24cc093d9712e7153d71b6ad66b52fe8cfc9
X-GitHub-Login: erplsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grocy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index 18374dbac41a..4976249fa375 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "grocy";
-  version = "4.3.0";
+  version = "4.4.2";
 
   src = fetchFromGitHub {
     owner = "grocy";
     repo = "grocy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Lc3NUZ7Huiyt887kCHL6lshow3+Pqrq8h1NV+CFHGs=";
+    hash = "sha256-jIlFQFXtxZ/rrPs9iSCn32scXPgi1ed4o8qXKm/WrrQ=";
   };
 
-  vendorHash = "sha256-0Hn9dp5ASF0R2L0HTeQ9nSSN7dZgk1a4mv+ZkNMm+k8=";
+  vendorHash = "sha256-DxxFL0eRI3dyanVDF1ULCP01qWXOBIBGZd1gPO8Gvak=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-l8uYMBMufbSHhxNxqqA0BqCLqUYubjIpgevaenzy5Ic=";
+    hash = "sha256-iym+kdnjkcQtIIe800Q4BYR7/vLl63XT62FtDJnjqkw=";
   };
 
   nativeBuildInputs = [
