From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cucumber: format with nixpkgs-fmt
Date: Tue, 24 Oct 2023 18:43:33 +0000
Message-ID: <263207.patch.527a1a04a1b7@nixpkgs.nixlore.dev>
In-Reply-To: <263207@nixpkgs.nixlore.dev>
References: <263207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263207/commits/527a1a04a1b7d26486108d70c2f89ee09ba3cb6c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cucumber/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/cucumber/default.nix b/pkgs/development/tools/cucumber/default.nix
index fdd77be07f7f..d13d5030b12c 100644
--- a/pkgs/development/tools/cucumber/default.nix
+++ b/pkgs/development/tools/cucumber/default.nix
@@ -9,9 +9,9 @@ bundlerApp {
 
   meta = with lib; {
     description = "A tool for executable specifications";
-    homepage    = "https://cucumber.io/";
-    license     = with licenses; mit;
+    homepage = "https://cucumber.io/";
+    license = licenses.mit;
     maintainers = with maintainers; [ manveru nicknovitski ];
-    platforms   = platforms.unix;
+    platforms = platforms.unix;
   };
 }
