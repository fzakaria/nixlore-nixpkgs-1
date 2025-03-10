From: "Bryan Bennett" <Bryan.Bennett@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.simplekv: Add bbenne10 as maintainer
Date: Mon, 10 Mar 2025 19:59:23 +0000
Message-ID: <388796.patch.01b6a6d00f7a@nixpkgs.nixlore.dev>
In-Reply-To: <388796@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796/commits/01b6a6d00f7ab75cfc16721b840d3a32c416ced1
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplekv/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
index 85828fdb1ead..b47cef41fc9c 100644
--- a/pkgs/development/python-modules/simplekv/default.nix
+++ b/pkgs/development/python-modules/simplekv/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/mbr/simplekv";
     changelog = "https://github.com/mbr/simplekv/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [
+      fab
+      bbenne10
+    ];
   };
 }
