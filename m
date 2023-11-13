From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.bc-python-hcl2: fix homepage
Date: Mon, 13 Nov 2023 07:18:01 +0000
Message-ID: <267156.patch.e0151e626c01@nixpkgs.nixlore.dev>
In-Reply-To: <267156@nixpkgs.nixlore.dev>
References: <267156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267156/commits/e0151e626c014b7c2808427519de9eaf1193442d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bc-python-hcl2/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
index 16ba6f02fb1d..df32ad3fac11 100644
--- a/pkgs/development/python-modules/bc-python-hcl2/default.nix
+++ b/pkgs/development/python-modules/bc-python-hcl2/default.nix
@@ -40,9 +40,7 @@ buildPythonPackage rec {
       This parser only supports HCL2 and isn't backwards compatible with HCL v1.
       It can be used to parse any HCL2 config file such as Terraform.
     '';
-    # Although this is the main homepage from PyPi but it is also a homepage
-    # of another PyPi package (python-hcl2). But these two are different.
-    homepage = "https://github.com/amplify-education/python-hcl2";
+    homepage = "https://github.com/bridgecrewio/python-hcl2";
     license = licenses.mit;
     maintainers = with maintainers; [ anhdle14 ];
   };
