From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] e1s: fix changelog url
Date: Sat, 28 Sep 2024 00:17:22 +0000
Message-ID: <344978.patch.594866cff8f1@nixpkgs.nixlore.dev>
In-Reply-To: <344978@nixpkgs.nixlore.dev>
References: <344978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344978/commits/594866cff8f1399381b95b471482c91de0f507b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e1/e1s/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
index 7c87aef92d7c..3bae6c60d524 100644
--- a/pkgs/by-name/e1/e1s/package.nix
+++ b/pkgs/by-name/e1/e1s/package.nix
@@ -18,7 +18,7 @@ buildGoModule {
   meta = with lib; {
     description = "Easily Manage AWS ECS Resources in Terminal 🐱";
     homepage = "https://github.com/keidarcy/e1s";
-    changelog = "https://github.com/derailed/e1s/releases/tag/v${version}";
+    changelog = "https://github.com/keidarcy/e1s/releases/tag/v${version}";
     license = licenses.mit;
     mainProgram = "e1s";
     maintainers = with maintainers; [ zelkourban ];
