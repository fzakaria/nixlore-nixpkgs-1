From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] atlassian-bamboo: remove techknowlogick from maintainers
Date: Sat, 02 Nov 2024 03:27:16 +0000
Message-ID: <353049.patch.e79e06c8f411@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/e79e06c8f41185c115d5e5ca3200e2bed96b131d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/bamboo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
index b5e97a87da56..9df4a0ed055e 100644
--- a/pkgs/servers/atlassian/bamboo.nix
+++ b/pkgs/servers/atlassian/bamboo.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.atlassian.com/software/bamboo";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = with licenses; [ unfree ];
-    maintainers = with maintainers; [ techknowlogick ];
+    maintainers = with maintainers; [ ];
   };
 }
