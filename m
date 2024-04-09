From: "samrose" <samuel.rose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chore: cleanup comment
Date: Tue, 09 Apr 2024 01:59:12 +0000
Message-ID: <302714.patch.fd20ca2411b8@nixpkgs.nixlore.dev>
In-Reply-To: <302714@nixpkgs.nixlore.dev>
References: <302714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302714/commits/fd20ca2411b8a4f310ec10d4a3baf8fc4386c379
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supabase/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index 0c6291508bd9..703ce38c34ef 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -31,8 +31,6 @@ python3Packages.buildPythonPackage rec {
   # tests are not in pypi package
   doCheck = false;
 
-  # passthru.tests = nixosTests.pinnwand;
-
   meta = with lib; {
     homepage = "https://github.com/supabase-community/supabase-py";
     license = licenses.mit;
