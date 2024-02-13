From: "Stanislav Krupoderov" <pashelper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yandex-browser-beta: 23.9.1.1028-1 -> 24.1.1.939-1
Date: Tue, 13 Feb 2024 12:52:29 +0000
Message-ID: <288535.patch.ebcce0d07a59@nixpkgs.nixlore.dev>
In-Reply-To: <288535@nixpkgs.nixlore.dev>
References: <288535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288535/commits/ebcce0d07a595fdec701b0b9ee6914d76f3e3a09
X-GitHub-Login: iNode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 8ec28cc15f01..f7be51477bd4 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -55,13 +55,13 @@
 let
   version = {
     corporate = "23.9.1.1016-1";
-    beta = "23.9.1.1028-1";
+    beta = "24.1.1.939-1";
     stable = "24.1.1.917-1";
   }.${edition};
 
   hash = {
     corporate = "sha256-A/MjphA6vefDzPmShpPbgjDTl4WnCiZWuHofy1Djrzc=";
-    beta = "sha256-vnz1weMwR3V/mBNzrJ0iqnA/aifYTCucW+9kyy/0SnA=";
+    beta = "sha256-Meswp1aeNTBr79l7XGWqJT9qqUdOfSzIpdL1L29UfJw=";
     stable = "sha256-szi6rQs6K00Wrd/liYroMwD9OqwYWCrQFmZBjRTGESo=";
   }.${edition};
 
