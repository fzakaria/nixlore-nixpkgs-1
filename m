From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selenium-manager: 4.40.0 -> 4.47.0
Date: Fri, 28 Mar 2025 18:33:16 +0000
Message-ID: <394073.patch.61d24f754da3@nixpkgs.nixlore.dev>
In-Reply-To: <394073@nixpkgs.nixlore.dev>
References: <394073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394073/commits/61d24f754da3b84e683d994a1bd38179cf1dd1c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selenium-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/selenium-manager/package.nix b/pkgs/by-name/se/selenium-manager/package.nix
index 3a2217995c44..2b2ef5469b64 100644
--- a/pkgs/by-name/se/selenium-manager/package.nix
+++ b/pkgs/by-name/se/selenium-manager/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "selenium-manager";
-  version = "4.40.0";
+  version = "4.47.0";
 
   src = fetchFromGitHub {
     owner = "SeleniumHQ";
     repo = "selenium";
     tag = "selenium-${version}";
-    hash = "sha256-Yfm2kpAmmEUP+m48PQf09UvFPeGBxd0ukqTtVah5h+E=";
+    hash = "sha256-SioC0yxVHVa4Ez7pVp+kmQFyFAPLjVtW+/PAj6jbatI=";
   };
 
   sourceRoot = "${src.name}/rust";
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     ./disable-telemetry.patch
   ];
 
-  cargoHash = "sha256-D7lki2/xWcNStcHIS8q1fTkW+37Q+m/yetn05DwA2C8=";
+  cargoHash = "sha256-H5X/7BPon6iA+Qn/OKL8GY+pc9xhRmATMRCrsH3ExCE=";
 
   # TODO: enable tests
   # The test suite depends on a number of browsers and network requests,
