From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dr14_tmeter: remove adisbladis as maintainer
Date: Thu, 17 Oct 2024 02:38:54 +0000
Message-ID: <349184.patch.c2839dee0f4b@nixpkgs.nixlore.dev>
In-Reply-To: <349184@nixpkgs.nixlore.dev>
References: <349184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349184/commits/c2839dee0f4b17fedb8743e95047f58836a2aedf
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/dr14_tmeter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/dr14_tmeter/default.nix b/pkgs/applications/audio/dr14_tmeter/default.nix
index 6ae27b93f29e..90ce4b28a0d4 100644
--- a/pkgs/applications/audio/dr14_tmeter/default.nix
+++ b/pkgs/applications/audio/dr14_tmeter/default.nix
@@ -25,6 +25,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "dr14_tmeter";
     license = licenses.gpl3Plus;
     homepage = "http://dr14tmeter.sourceforge.net/";
-    maintainers = [ maintainers.adisbladis ];
+    maintainers = [ ];
   };
 }
