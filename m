From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyscf: Enable aarch64-darwin
Date: Tue, 01 Jul 2025 01:28:46 +0000
Message-ID: <421373.patch.147d2f07d142@nixpkgs.nixlore.dev>
In-Reply-To: <421373@nixpkgs.nixlore.dev>
References: <421373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421373/commits/147d2f07d14268c11c56d4ad8a4f751496d05338
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index a49096def838..daa3e498684a 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -117,6 +117,7 @@ buildPythonPackage rec {
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
+      "aarch64-darwin"
     ];
     maintainers = [ lib.maintainers.sheepforce ];
   };
