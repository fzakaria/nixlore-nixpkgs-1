From: "Kimb" <mccartykim@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llm: add mccartykim to meta.maintainers
Date: Sat, 07 Sep 2024 00:32:30 +0000
Message-ID: <340225.patch.688184a5fcb5@nixpkgs.nixlore.dev>
In-Reply-To: <340225@nixpkgs.nixlore.dev>
References: <340225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340225/commits/688184a5fcb56035854c01c46eb31bca29f4237b
X-GitHub-Login: mccartykim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 7680577f6316..985e1d284cf8 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -81,7 +81,10 @@ let
       changelog = "https://github.com/simonw/llm/releases/tag/${version}";
       license = licenses.asl20;
       mainProgram = "llm";
-      maintainers = with maintainers; [ aldoborrero ];
+      maintainers = with maintainers; [
+        aldoborrero
+        mccartykim
+      ];
     };
   };
 
