From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-intro-and-ref: 0.0-unstable-2024-08-31 -> 0-unstable-2025-03-09
Date: Sun, 16 Mar 2025 18:31:15 +0000
Message-ID: <390453.patch.57b8c66e11ac@nixpkgs.nixlore.dev>
In-Reply-To: <390453@nixpkgs.nixlore.dev>
References: <390453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390453/commits/57b8c66e11acfbd9367161d4d29858aea5ab4e46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-intro-and-ref/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index b1b212e1c765..bdc17ec47a98 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-intro-and-ref";
-  version = "0.0-unstable-2024-08-31";
+  version = "0-unstable-2025-03-09";
 
   src = fetchFromSavannah {
     repo = "c-intro-and-ref";
-    rev = "62962013107481127176ef04d69826e41f51313c";
-    hash = "sha256-Fmli3x8zvPntvCvV/wbEkxWzW9uDMZgCElPkKo9TS6Y=";
+    rev = "11723f5d07331708985dfd3eb9b05163dde990e5";
+    hash = "sha256-quTeOQKTX/Aq78vMJPsjVQyisADzWm9mtLE1HoJByl4=";
   };
 
   nativeBuildInputs = [
