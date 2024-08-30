From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python311Packages.bindep: remove melkor333 from maintainers
Date: Fri, 30 Aug 2024 21:20:23 +0000
Message-ID: <338474.patch.52d83592fd3e@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474/commits/52d83592fd3ec30e8df3ebad2f64ff42c3514073
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bindep/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
index 6d8c2d0a5a22..3927c841b6e3 100644
--- a/pkgs/development/python-modules/bindep/default.nix
+++ b/pkgs/development/python-modules/bindep/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     description = "Bindep is a tool for checking the presence of binary packages needed to use an application / library";
     homepage = "https://docs.opendev.org/opendev/bindep/latest/";
     license = licenses.asl20;
-    maintainers = teams.openstack.members ++ (with maintainers; [ melkor333 ]);
+    maintainers = teams.openstack.members;
   };
 }
