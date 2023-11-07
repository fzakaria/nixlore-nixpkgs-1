From: "Felix Uhl" <felix.uhl@netlight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] persepolis: add iFreilicht as a maintainer
Date: Tue, 07 Nov 2023 12:18:51 +0000
Message-ID: <266050.patch.10438abd0ba8@nixpkgs.nixlore.dev>
In-Reply-To: <266050@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050/commits/10438abd0ba837e17896bec70cd6f1590dee83eb
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/persepolis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index 4a765dcbae68..ac8f4bd3ee98 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -76,6 +76,6 @@ buildPythonApplication rec {
     description = "Persepolis Download Manager is a GUI for aria2";
     homepage = "https://persepolisdm.github.io/";
     license = licenses.gpl3;
-    maintainers = [ ];
+    maintainers = with maintainers; [ iFreilicht ];
   };
 }
