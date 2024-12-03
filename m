From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbus-next: remove sfrijters as maintainer
Date: Tue, 03 Dec 2024 16:26:22 +0000
Message-ID: <361482.patch.b81696e12709@nixpkgs.nixlore.dev>
In-Reply-To: <361482@nixpkgs.nixlore.dev>
References: <361482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361482/commits/b81696e1270919a8cd11da226b0372009ae5ca76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use this package and upstream seems abandoned.

(cherry picked from commit 1850f582bf9e038abac903f6d40424bb4d82c613)
---
 pkgs/development/python-modules/dbus-next/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index 2b79a0e7df64..6e8cf203f545 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -52,6 +52,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/altdesktop/python-dbus-next";
     changelog = "https://github.com/altdesktop/python-dbus-next/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ sfrijters ];
+    maintainers = with maintainers; [ ];
   };
 }
