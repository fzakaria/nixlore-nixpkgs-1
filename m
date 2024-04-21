From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkon: fix build
Date: Sun, 21 Apr 2024 13:08:33 +0000
Message-ID: <305734.patch.ef4d2c116fd8@nixpkgs.nixlore.dev>
In-Reply-To: <305734@nixpkgs.nixlore.dev>
References: <305734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305734/commits/ef4d2c116fd8e971d7321855ed7ee5f85a79e597
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/falkon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
index bc8125b99ec8..0e2cb41768cc 100644
--- a/pkgs/kde/gear/falkon/default.nix
+++ b/pkgs/kde/gear/falkon/default.nix
@@ -9,7 +9,7 @@
 mkKdeDerivation {
   pname = "falkon";
 
-  extraNativeBuildInputs = [qttools qtwebchannel qtwebengine];
+  extraNativeBuildInputs = [qttools qtwebchannel qtwebengine python3Packages.python];
   extraBuildInputs = [extra-cmake-modules qtwebchannel qtwebengine python3Packages.pyside6];
   meta.mainProgram = "falkon";
 }
