From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] poster3: change maintainers to TheBrainScrambler
Date: Fri, 05 Jan 2024 10:17:44 +0000
Message-ID: <278911.patch.02a9696335ae@nixpkgs.nixlore.dev>
In-Reply-To: <278911@nixpkgs.nixlore.dev>
References: <278911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278911/commits/02a9696335ae1e76022257387334a3f72c9eecbf
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poster3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/poster3/default.nix b/pkgs/development/python-modules/poster3/default.nix
index 09e8055bdd91..56fd310c103f 100644
--- a/pkgs/development/python-modules/poster3/default.nix
+++ b/pkgs/development/python-modules/poster3/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "Streaming HTTP uploads and multipart/form-data encoding";
     homepage = "https://atlee.ca/software/poster/";
     license = licenses.mit;
-    maintainers = with maintainers; [ WhittlesJr ];
+    maintainers = with maintainers; [ TheBrainScrambler ];
   };
 }
