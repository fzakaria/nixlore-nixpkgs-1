From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ardour: add ryand56 as maintainer
Date: Wed, 18 Jun 2025 13:14:13 +0000
Message-ID: <417840.patch.daede59496a5@nixpkgs.nixlore.dev>
In-Reply-To: <417840@nixpkgs.nixlore.dev>
References: <417840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417840/commits/daede59496a54fffbfc29506b1069fac9e41f1e2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d36d44d810f1e327ece3c0117de80aac12ebe3d)
---
 pkgs/applications/audio/ardour/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index bc2045605e53..fcd55f4d2784 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -230,6 +230,7 @@ in {
     maintainers = with lib.maintainers; [
       magnetophon
       mitchmindtree
+      ryand56
     ];
   };
 })
