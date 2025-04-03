From: "Franco Cortesi" <cortesifranco3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inv-sig-helper: version = 0-unstable-2025-04-03; -> 0-unstable-2025-04-03
Date: Thu, 03 Apr 2025 18:18:14 +0000
Message-ID: <395814.patch.4746e0a42028@nixpkgs.nixlore.dev>
In-Reply-To: <395814@nixpkgs.nixlore.dev>
References: <395814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395814/commits/4746e0a4202823bdc53349a936aaa0c954a1abb1
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inv-sig-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 32c722b7153d..570b9ea5a812 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "inv-sig-helper";
-  version = "0-unstable-2025-03-27";
+  version = 0-unstable-2025-04-03;
 
   src = fetchFromGitHub {
     owner = "iv-org";
     repo = "inv_sig_helper";
-    rev = "1c70bf6375d9f31a459d8d1e409dd3fb5d5f175c";
-    hash = "sha256-MGU7MXFZkJjM0OGiqxs2RQGbPaiRB23w78iZKSo/4hk=";
+  rev = "9073c15822c33ffefa27b55ef2d05fbddfc03273";
+  hash = "1yl343bhabx3cf9s4mpgr1j3zsyxcafxilnsgywssdrkak3swmhx";
   };
 
   useFetchCargoVendor = true;
