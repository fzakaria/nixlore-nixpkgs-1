From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: fix babashka docs format
Date: Sun, 17 Nov 2024 06:14:00 +0000
Message-ID: <356643.patch.4cadc5e868bf@nixpkgs.nixlore.dev>
In-Reply-To: <356643@nixpkgs.nixlore.dev>
References: <356643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356643/commits/4cadc5e868bfd13c16b61914e8c333ddf05f5790
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index aa28241bcaa2..95f23fda2af3 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -587,8 +587,8 @@ rec {
     ''
       (println "hello world")
     ''
-    :::
     ```
+    :::
   */
   writeBabashka =
     name:
