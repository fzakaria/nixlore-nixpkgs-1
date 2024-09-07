From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: set spdx for Ubuntu font license
Date: Sat, 07 Sep 2024 19:31:21 +0000
Message-ID: <340360.patch.bafae5bf436a@nixpkgs.nixlore.dev>
In-Reply-To: <340360@nixpkgs.nixlore.dev>
References: <340360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340360/commits/bafae5bf436a988527a79273c19058cd9e4a4a65
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9affe6a2d63c..3a630c9fbdb7 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1223,6 +1223,7 @@ lib.mapAttrs mkLicense ({
   };
 
   ufl = {
+    spdxId = "Ubuntu-font-1.0";
     fullName = "Ubuntu Font License 1.0";
     url = "https://ubuntu.com/legal/font-licence";
   };
