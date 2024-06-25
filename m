From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nextcloud27: 27.1.10 -> 27.1.11
Date: Tue, 25 Jun 2024 12:52:04 +0000
Message-ID: <322409.patch.01fb487f7677@nixpkgs.nixlore.dev>
In-Reply-To: <322409@nixpkgs.nixlore.dev>
References: <322409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322409/commits/01fb487f76773614254381d8bc0576c8051b4044
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v27.1.11
Will be EOL by the end of the month, hence marking it as such.
---
 pkgs/servers/nextcloud/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 61a1bbef71e1..84a98019dfa8 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -43,9 +43,10 @@ let
   };
 in {
   nextcloud27 = generic {
-    version = "27.1.10";
-    hash = "sha256-lD4ScNdxp8gNqisy5ylM6MO3e56u9yrYs4SH1YyFB1Y=";
+    version = "27.1.11";
+    hash = "sha256-Tt0lcPTINEL48PBhb7d07SZjsRz59upJ55WrQ67vlkU=";
     packages = nextcloud27Packages;
+    eol = true;
   };
 
   nextcloud28 = generic {
