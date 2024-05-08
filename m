From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] doc: improve description
Date: Wed, 08 May 2024 20:51:56 +0000
Message-ID: <310201.patch.7305e575cd6c@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/7305e575cd6c011a8bbe16f9972513e9b2e619a2
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/tools/networking/zap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index cb652b4ba71b..91800bef516c 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -23,7 +23,7 @@ let
 
   meta = with lib; {
     homepage = "https://www.zaproxy.org/";
-    description = "An open-source web application security scanner";
+    description = "Open-source web application security scanner";
     maintainers = with maintainers; [ mog rafael ];
     platforms = platforms.unix;
     license = licenses.asl20;
