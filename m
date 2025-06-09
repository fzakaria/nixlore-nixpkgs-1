From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.librosa: drop GuillaumeDesforges as maintainer
Date: Mon, 09 Jun 2025 20:01:57 +0000
Message-ID: <415401.patch.22a14cb7c596@nixpkgs.nixlore.dev>
In-Reply-To: <415401@nixpkgs.nixlore.dev>
References: <415401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415401/commits/22a14cb7c596d321d930c615b4219db77fba93a9
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 63535a003d46..8e2fd215c599 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -119,9 +119,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/librosa/librosa";
     changelog = "https://github.com/librosa/librosa/releases/tag/${version}";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [
-      GuillaumeDesforges
-      carlthome
-    ];
+    maintainers = with lib.maintainers; [ carlthome ];
   };
 }
