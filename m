From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stem: init at 1.8.2
Date: Thu, 04 Apr 2024 14:24:08 +0000
Message-ID: <301559.patch.7a078a641a91@nixpkgs.nixlore.dev>
In-Reply-To: <301559@nixpkgs.nixlore.dev>
References: <301559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301559/commits/7a078a641a913d5a071127a991780bc7df5a589c
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/stem/default.nix b/pkgs/development/tools/stem/default.nix
index ba7ce24611b1..f103bc167bc4 100644
--- a/pkgs/development/tools/stem/default.nix
+++ b/pkgs/development/tools/stem/default.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonPackage rec {
   meta = with lib; {
     description = "Stem is a Python controller library for Tor";
     homepage = "https://stem.torproject.org/";
-    license = with licenses.gpl3Only;
+    license = with licenses; [ gpl3Only ];
     maintainers = with maintainers; [ tochiaha ];
     mainProgram = "tor-prompt";
   };
