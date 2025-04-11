From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] khal: add antonmosich as maintainer
Date: Fri, 11 Apr 2025 09:18:04 +0000
Message-ID: <397896.patch.30290db7e54c@nixpkgs.nixlore.dev>
In-Reply-To: <397896@nixpkgs.nixlore.dev>
References: <397896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397896/commits/30290db7e54c31ffdd40b380bf931b9722abe036
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index 9c72b3acc06c..974d71af3065 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -93,6 +93,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://lostpackets.de/khal/";
     changelog = "https://github.com/pimutils/khal/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ antonmosich ];
   };
 }
