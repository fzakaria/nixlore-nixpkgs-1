From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] d2: add `meta.mainProgram` attribute
Date: Tue, 14 Nov 2023 17:58:33 +0000
Message-ID: <267498.patch.cd23e5178ee9@nixpkgs.nixlore.dev>
In-Reply-To: <267498@nixpkgs.nixlore.dev>
References: <267498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267498/commits/cd23e5178ee90c34ebcb7121c66015d09e1e432f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/d2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
index bca032d6ddf9..5ebddb022080 100644
--- a/pkgs/tools/text/d2/default.nix
+++ b/pkgs/tools/text/d2/default.nix
@@ -50,6 +50,7 @@ buildGoModule rec {
     description = "A modern diagram scripting language that turns text to diagrams";
     homepage = "https://d2lang.com";
     license = licenses.mpl20;
+    mainProgram = "d2";
     maintainers = with maintainers; [ dit7ya kashw2 ];
   };
 }
