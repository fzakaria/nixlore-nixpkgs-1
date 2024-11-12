From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] onioncircuits: rename maintainer
Date: Tue, 12 Nov 2024 11:09:47 +0000
Message-ID: <355397.patch.6a40188c791c@nixpkgs.nixlore.dev>
In-Reply-To: <355397@nixpkgs.nixlore.dev>
References: <355397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355397/commits/6a40188c791cbce3ab713a8614f817cbcd1134d1
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onioncircuits/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onioncircuits/package.nix b/pkgs/by-name/on/onioncircuits/package.nix
index e5979a0f7084..e15509925bcb 100644
--- a/pkgs/by-name/on/onioncircuits/package.nix
+++ b/pkgs/by-name/on/onioncircuits/package.nix
@@ -42,7 +42,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "GTK application to display Tor circuits and streams";
     mainProgram = "onioncircuits";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ milran ];
+    maintainers = with maintainers; [ wattmto ];
   };
 }
 
