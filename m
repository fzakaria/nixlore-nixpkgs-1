From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fcitx5: drop superfluous use of libsForQt5.callPackage
Date: Mon, 08 Jan 2024 21:16:02 +0000
Message-ID: <279683.patch.9336fcc5ae4f@nixpkgs.nixlore.dev>
In-Reply-To: <279683@nixpkgs.nixlore.dev>
References: <279683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279683/commits/9336fcc5ae4fa579b6f3fb7f0e68277d875ec435
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f80f4ef1290..eb3c504e945b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8042,7 +8042,7 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5 = libsForQt5.callPackage ../tools/inputmethods/fcitx5 { };
+  fcitx5 = callPackage ../tools/inputmethods/fcitx5 { };
 
   fcitx5-with-addons = callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
 
