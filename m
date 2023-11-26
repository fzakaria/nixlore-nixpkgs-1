From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nhentai: set `meta.mainProgram`
Date: Sun, 26 Nov 2023 19:18:47 +0000
Message-ID: <270236.patch.8880f0272f7c@nixpkgs.nixlore.dev>
In-Reply-To: <270236@nixpkgs.nixlore.dev>
References: <270236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270236/commits/8880f0272f7cc69d7f70a6d28a294af105094bff
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nhentai/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
index f6c2e396394c..db0f7028415b 100644
--- a/pkgs/applications/misc/nhentai/default.nix
+++ b/pkgs/applications/misc/nhentai/default.nix
@@ -31,5 +31,6 @@ python3Packages.buildPythonApplication rec {
     description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
+    mainProgram = "nhentai";
   };
 }
