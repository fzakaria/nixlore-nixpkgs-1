From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cozy: add aleksana as maintainer
Date: Fri, 05 Apr 2024 17:55:41 +0000
Message-ID: <301895.patch.c1b2e9f22fb4@nixpkgs.nixlore.dev>
In-Reply-To: <301895@nixpkgs.nixlore.dev>
References: <301895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301895/commits/c1b2e9f22fb4760e92e9a5b3b9c316d86f127804
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cozy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
index 36bd542eee75..65cad453f6b7 100644
--- a/pkgs/applications/audio/cozy/default.nix
+++ b/pkgs/applications/audio/cozy/default.nix
@@ -66,7 +66,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "A modern audio book player for Linux";
     homepage = "https://cozy.geigi.de/";
-    maintainers = [ maintainers.makefu ];
+    maintainers = with maintainers; [ makefu aleksana ];
     license = licenses.gpl3Plus;
     mainProgram = "com.github.geigi.cozy";
     platforms = platforms.linux;
