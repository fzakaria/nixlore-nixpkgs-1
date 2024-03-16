From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stog: update meta
Date: Sat, 16 Mar 2024 00:58:04 +0000
Message-ID: <296297.patch.6f15b7704b1b@nixpkgs.nixlore.dev>
In-Reply-To: <296297@nixpkgs.nixlore.dev>
References: <296297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296297/commits/6f15b7704b1bac814309d219eaf48dcf5ad6e28f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stog/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/stog/default.nix b/pkgs/applications/misc/stog/default.nix
index 69fe2980dcfd..1efcf5d256dc 100644
--- a/pkgs/applications/misc/stog/default.nix
+++ b/pkgs/applications/misc/stog/default.nix
@@ -39,7 +39,9 @@ buildDunePackage rec {
   meta = with lib; {
     description = "XML documents and web site compiler";
     homepage = "https://www.good-eris.net/stog";
-    license = licenses.lgpl3;
+    changelog = "https://framagit.org/zoggy/stog/-/raw/${src.rev}/Changes";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ regnat ];
+    mainProgram = "stog";
   };
 }
