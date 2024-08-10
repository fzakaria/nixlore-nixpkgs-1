From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ijq: add mattpolzin as maintainer
Date: Sat, 10 Aug 2024 22:31:58 +0000
Message-ID: <333783.patch.4559a4d55105@nixpkgs.nixlore.dev>
In-Reply-To: <333783@nixpkgs.nixlore.dev>
References: <333783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333783/commits/4559a4d5510579683c7f1cc8dcf1f30d71746c1d
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ijq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ijq/default.nix b/pkgs/development/tools/ijq/default.nix
index 741f8f9f99e8..6c970736ac84 100644
--- a/pkgs/development/tools/ijq/default.nix
+++ b/pkgs/development/tools/ijq/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     mainProgram = "ijq";
     homepage = "https://git.sr.ht/~gpanders/ijq";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ justinas SuperSandro2000 ];
+    maintainers = with maintainers; [ justinas mattpolzin SuperSandro2000 ];
   };
 }
