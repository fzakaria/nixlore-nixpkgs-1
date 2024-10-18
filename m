From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud30: 30.0.0 -> 30.0.1
Date: Fri, 18 Oct 2024 15:08:14 +0000
Message-ID: <349551.patch.a3f19f0f3cea@nixpkgs.nixlore.dev>
In-Reply-To: <349551@nixpkgs.nixlore.dev>
References: <349551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349551/commits/a3f19f0f3cea537f02ee5a0630d6d54b8eca14e0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v30.0.1
(cherry picked from commit 84768649a29a394bf5fd45c3f417ee4b9c66616f)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index afc9a4c6a1ab..e5b81158e801 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,8 +63,8 @@ in {
   };
 
   nextcloud30 = generic {
-    version = "30.0.0";
-    hash = "sha256-GNeoCVe7U+lPsESS9rUhNDTdo+naEtn3iZl2h8hWTmA=";
+    version = "30.0.1";
+    hash = "sha256-eewv+tYjG9j8xKuqzBLlrFHmcNCJr/s3lINZLNoP3Ms=";
     packages = nextcloud30Packages;
   };
 
