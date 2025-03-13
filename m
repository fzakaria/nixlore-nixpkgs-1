From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/90] kanidm_1_4: mark EOL
Date: Thu, 13 Mar 2025 03:11:12 +0000
Message-ID: <389419.patch.9444026eb289@nixpkgs.nixlore.dev>
In-Reply-To: <389419@nixpkgs.nixlore.dev>
References: <389419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389419/commits/9444026eb289ecac3c463b358bdcec89d1274110
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e327fbca45ce29410df3a87fb1a15512307fcdd)
---
 pkgs/by-name/ka/kanidm/1_4.nix | 1 +
 pkgs/top-level/release.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kanidm/1_4.nix b/pkgs/by-name/ka/kanidm/1_4.nix
index a87b8eb4f11e..da046ce65626 100644
--- a/pkgs/by-name/ka/kanidm/1_4.nix
+++ b/pkgs/by-name/ka/kanidm/1_4.nix
@@ -3,4 +3,5 @@ import ./generic.nix {
   hash = "sha256-pjJyq52wO5p34LN2Jmt0npgWBDcWin8gIX4skZ7Ff8E=";
   cargoHash = "sha256-33HRoH/vWPe/wOZJtQLWV9eBocbj0iR/XUu4zMehu8M=";
   patchDir = ./patches/1_4;
+  unsupported = true;
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 252789e63392..938bb47cf890 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -37,6 +37,7 @@
       permittedInsecurePackages = [
         "olm-3.2.16" # see PR #347899
         "kanidm_1_3-1.3.3"
+        "kanidm_1_4-1.4.6"
       ];
     };
 
