From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nextcloud30: 30.0.1 -> 30.0.2
Date: Mon, 11 Nov 2024 21:14:28 +0000
Message-ID: <355280.patch.6ef267a95332@nixpkgs.nixlore.dev>
In-Reply-To: <355280@nixpkgs.nixlore.dev>
References: <355280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355280/commits/6ef267a95332f66269a30b1f4f2170e9e663c66b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v30.0.2
(cherry picked from commit 19a8336a3a05e8cb4216abf404cec9b15bbeaf9c)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 93f5419776cd..719bc92f186c 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,8 +63,8 @@ in {
   };
 
   nextcloud30 = generic {
-    version = "30.0.1";
-    hash = "sha256-eewv+tYjG9j8xKuqzBLlrFHmcNCJr/s3lINZLNoP3Ms=";
+    version = "30.0.2";
+    hash = "sha256-kpu4BF6WIW/iKmXc1mJ55b17oauynZm/QB1CO2RqRF8=";
     packages = nextcloud30Packages;
   };
 
