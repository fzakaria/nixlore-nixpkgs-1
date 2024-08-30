From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python311Packages.bindep: add meta.mainProgram
Date: Fri, 30 Aug 2024 21:20:24 +0000
Message-ID: <338474.patch.8b4fa8c7abd2@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474/commits/8b4fa8c7abd26810bd51c38896c999c264663d58
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bindep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
index 3927c841b6e3..7feb91d8d971 100644
--- a/pkgs/development/python-modules/bindep/default.nix
+++ b/pkgs/development/python-modules/bindep/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     description = "Bindep is a tool for checking the presence of binary packages needed to use an application / library";
     homepage = "https://docs.opendev.org/opendev/bindep/latest/";
     license = licenses.asl20;
+    mainProgram = "bindep";
     maintainers = teams.openstack.members;
   };
 }
