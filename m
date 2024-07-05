From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] soundconverter: add aleksana to maintainers
Date: Fri, 05 Jul 2024 05:26:19 +0000
Message-ID: <324731.patch.14cb110d9470@nixpkgs.nixlore.dev>
In-Reply-To: <324731@nixpkgs.nixlore.dev>
References: <324731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324731/commits/14cb110d94705710029d1a660ca0b26a402a43cb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/soundconverter/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
index 0c1ac2e2476f..5e5303bb1da3 100644
--- a/pkgs/applications/audio/soundconverter/default.nix
+++ b/pkgs/applications/audio/soundconverter/default.nix
@@ -109,6 +109,9 @@ python3Packages.buildPythonApplication rec {
     '';
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jakubgs ];
+    maintainers = with lib.maintainers; [
+      jakubgs
+      aleksana
+    ];
   };
 }
