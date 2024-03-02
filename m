From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] persepolis: fix incorrect meta fields
Date: Sat, 02 Mar 2024 17:49:06 +0000
Message-ID: <292837.patch.b502a1d4d5f4@nixpkgs.nixlore.dev>
In-Reply-To: <292837@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837/commits/b502a1d4d5f4e4f7f68afc26bbdb1d8bbab421ec
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/persepolis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index 6c51bbc437eb..79d936ee3b1a 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -86,10 +86,10 @@ buildPythonApplication rec {
   ];
 
   meta = with lib; {
-    description = "Persepolis Download Manager is a GUI for aria2";
+    description = "A GUI for aria2";
     mainProgram = "persepolis";
     homepage = "https://persepolisdm.github.io/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ iFreilicht ];
   };
 }
