From: "Seong-Heon Jung" <castlehoneyjung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] set mlton 20241230 as default mlton
Date: Sun, 08 Jun 2025 11:32:32 +0000
Message-ID: <414990.patch.66f05176f84a@nixpkgs.nixlore.dev>
In-Reply-To: <414990@nixpkgs.nixlore.dev>
References: <414990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414990/commits/66f05176f84a18725f2b0e2806e59888d4c8e084
X-GitHub-Login: Forthoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57780cdf596c..da15dfd76fef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5903,10 +5903,11 @@ with pkgs;
     mlton20180207Binary
     mlton20180207
     mlton20210117
+    mlton20241230
     mltonHEAD
     ;
 
-  mlton = mlton20210117;
+  mlton = mlton20241230;
 
   mono = mono6;
 
