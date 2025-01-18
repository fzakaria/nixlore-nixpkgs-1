From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud28: mark as eol
Date: Sat, 18 Jan 2025 23:13:08 +0000
Message-ID: <374903.patch.f671ee01eade@nixpkgs.nixlore.dev>
In-Reply-To: <374903@nixpkgs.nixlore.dev>
References: <374903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374903/commits/f671ee01eadea86b16621ef99003065cd8bd59c6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still keep it for ugprade purposes on this branch.
---
 pkgs/servers/nextcloud/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index d12ba27586ca..a87137a8ba4d 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -62,6 +62,7 @@ in
     version = "28.0.14";
     hash = "sha256-SpN/GIJIZCbJcD5Z7EspP2Ib6NCAt/hQFvYpkDw68zY=";
     packages = nextcloud28Packages;
+    eol = true;
   };
 
   nextcloud29 = generic {
