From: =?utf-8?q?Jo=C3=A9_Dupuis?= <joe@dupuis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rexml: 3.2.6 -> 3.2.8
Date: Thu, 23 May 2024 19:12:11 +0000
Message-ID: <314064.patch.5936c60b2df6@nixpkgs.nixlore.dev>
In-Reply-To: <314064@nixpkgs.nixlore.dev>
References: <314064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314064/commits/5936c60b2df6edf962ea4befa7ae0981cc9a3640
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0062a1d3305118b17c3854e92db78b464313b799)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 0528d45bef84..18819de3029c 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3127,10 +3127,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      sha256 = "sha256-CQioY4HZ+XOCRoDfTgp1QidmJy8DscDknbfnnCPbETU=";
       type = "gem";
     };
-    version = "3.2.6";
+    version = "3.2.8";
   };
   rmagick = {
     dependencies = ["observer" "pkg-config"];
