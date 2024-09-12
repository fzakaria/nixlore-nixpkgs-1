From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python311Packages.osprofiler: add meta.mainProgram
Date: Thu, 12 Sep 2024 18:32:25 +0000
Message-ID: <341431.patch.008e8512579b@nixpkgs.nixlore.dev>
In-Reply-To: <341431@nixpkgs.nixlore.dev>
References: <341431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341431/commits/008e8512579bd1e5b2b86b8d9d61ef2d0866f8c3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osprofiler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
index efcf777fd8a0..01c8c09f1c15 100644
--- a/pkgs/development/python-modules/osprofiler/default.nix
+++ b/pkgs/development/python-modules/osprofiler/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
     description = "OpenStack Library to profile request between all involved services";
     homepage = "https://opendev.org/openstack/osprofiler/";
     license = licenses.asl20;
+    mainProgram = "osprofiler";
     maintainers = teams.openstack.members;
   };
 }
