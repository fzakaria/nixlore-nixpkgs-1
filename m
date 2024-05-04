From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apostrophe: add aleksana as maintainers
Date: Sat, 04 May 2024 12:39:39 +0000
Message-ID: <309031.patch.ca30363956b0@nixpkgs.nixlore.dev>
In-Reply-To: <309031@nixpkgs.nixlore.dev>
References: <309031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309031/commits/ca30363956b0317592b82330aa7d1009bae02489
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apostrophe/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
index 649a763760fb..503e4ff2f194 100644
--- a/pkgs/by-name/ap/apostrophe/package.nix
+++ b/pkgs/by-name/ap/apostrophe/package.nix
@@ -109,7 +109,10 @@ python3Packages.buildPythonApplication rec {
     description = "A distraction free Markdown editor for GNU/Linux";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      aleksana
+    ];
     mainProgram = "apostrophe";
   };
 }
