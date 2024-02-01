From: "afresquet" <29437693+afresquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-awesome: 6.4.2 -> 6.5.2
Date: Thu, 01 Feb 2024 00:40:32 +0000
Message-ID: <285394.patch.86f33cd9a538@nixpkgs.nixlore.dev>
In-Reply-To: <285394@nixpkgs.nixlore.dev>
References: <285394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285394/commits/86f33cd9a538d1e29801f09ccaa839bc652118c3
X-GitHub-Login: afresquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index dfc808971b67..8705a07d2593 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -48,7 +48,7 @@ in
     hash = "sha256-gd23ZplNY56sm1lfkU3kPXUOmNmY5SRnT0qlQZRNuBo=";
   };
   v6 = font-awesome {
-    version = "6.4.2";
-    hash = "sha256-/utIhn7CWxlWXshcCUj57WuObRmLTGhTfQo7L6FDHqA=";
+    version = "6.5.2";
+    hash = "sha256-kUa/L/Krxb5v8SmtACCSC6CI3qTTOTr4Ss/FMRBlKuw=";
   };
 }
