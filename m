From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] d2: add meta.mainProgram and meta.changelog
Date: Mon, 30 Sep 2024 19:26:07 +0000
Message-ID: <345584.patch.9bf06f892d0c@nixpkgs.nixlore.dev>
In-Reply-To: <345584@nixpkgs.nixlore.dev>
References: <345584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345584/commits/9bf06f892d0c7fb572020cf5ab3f0353222e20ca
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/d2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
index 2ed6e2dfae88..4b36b32fe0a2 100644
--- a/pkgs/tools/text/d2/default.nix
+++ b/pkgs/tools/text/d2/default.nix
@@ -48,7 +48,9 @@ buildGo123Module rec {
 
   meta = with lib; {
     description = "Modern diagram scripting language that turns text to diagrams";
+    mainProgram = "d2";
     homepage = "https://d2lang.com";
+    changelog = "https://github.com/terrastruct/d2/releases/tag/v${version}";
     license = licenses.mpl20;
     maintainers = with maintainers; [ dit7ya kashw2 ];
   };
