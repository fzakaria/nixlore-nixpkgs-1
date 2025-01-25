From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ntfy: use https in meta.homepage
Date: Sat, 25 Jan 2025 18:01:50 +0000
Message-ID: <376764.patch.736314654d0e@nixpkgs.nixlore.dev>
In-Reply-To: <376764@nixpkgs.nixlore.dev>
References: <376764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376764/commits/736314654d0ede857a249cb06ae7afaea8bcd185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ntfy/default.nix b/pkgs/tools/misc/ntfy/default.nix
index 3a79df2eae56..5cb782c08d04 100644
--- a/pkgs/tools/misc/ntfy/default.nix
+++ b/pkgs/tools/misc/ntfy/default.nix
@@ -125,7 +125,7 @@ python.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Utility for sending notifications, on demand and when commands finish";
-    homepage = "http://ntfy.rtfd.org/";
+    homepage = "https://ntfy.rtfd.org/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ kamilchm ];
     mainProgram = "ntfy";
